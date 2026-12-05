param(
  [ValidateSet('NguyenTruongVu', 'NguyenTrongTin', 'PhanVanThi', 'TranQuangDuy', 'DoQuangToan', 'All')]
  [string]$Member,
  [Alias('Cases', 'Id')]
  [string[]]$Case,
  [Alias('DryRun')]
  [switch]$List
)

$ErrorActionPreference = 'Stop'

$groups = [ordered]@{
  NguyenTruongVu = @{
    Cases = @(
      'PROD_MGT_List-3',
      'PROD_MGT_Variant-5',
      'PROD_MGT_Variant-6',
      'PROD_MGT_Edit-3',
      'PROD_MGT_Delete-2',
      'ARTICLE_MGT_List-4',
      'ARTICLE_MGT_Comment-6',
      'WISHLIST_Add-2',
      'WISHLIST_Add-3',
      'WISHLIST_Move-1',
      'WISHLIST_DB-1'
    )
    Prerequisites = @(
      'ARTICLE_MGT_List-1',
      'ARTICLE_MGT_Detail-1',
      'WISHLIST_Add-4',
      'WISHLIST_View-4'
    )
    TestDir = 'Group06_23130390_NguyenTruongVu'
  }
  NguyenTrongTin = @{
    Cases = @(
      'AUTH_Login-6',
      'AUTH_Login-7',
      'AUTH_Login-4',
      'AUTH_Login-5',
      'USER_MGT_Add-2',
      'USER_MGT_Add-4',
      'USER_MGT_Add-6',
      'USER_MGT_List-2',
      'ADM_SHOP_AUTH-01',
      'ADM_SHOP_CREATE-01'
    )
    Prerequisites = @(
      'USER_MGT_List-1',
      'USER_MGT_Add-1'
    )
    TestDir = 'Group06_23130333_NguyenTrongTin'
  }
  PhanVanThi = @{
    Cases = @(
      'Filter-Price-1',
      'Filter-Price-6',
      'Filter-GUI-1',
      'Add-DeliveryAddress-1',
      'Add-DeliveryAddress-2',
      'Add-DeliveryAddress-7',
      'GUI-BankAccount-1',
      'Add-BankAccount-1',
      'Add-BankAccount-2',
      'Add-BankAccount-6'
    )
    Prerequisites = @()
    TestDir = 'Group06_23130309_PhanVanThi'
  }
  TranQuangDuy = @{
    Cases = @(
      'USER_KEY_Create_09',
      'USER_KEY_Create_05',
      'USER_KEY_Create_07',
      'USER_KEY_View_03',
      'PAY_View_02',
      'PAY_Checkout_01',
      'PAY_Checkout_02',
      'PAY_Checkout_05',
      'SIGN_View_01',
      'SIGN_Confirm_01'
    )
    Prerequisites = @()
    TestDir = 'Group06_23130081_TranQuangDuy'
  }
  DoQuangToan = @{
    Cases = @(
      'VOUCHER_Create_Success_001',
      'VOUCHER_EmptyCode_001',
      'VOUCHER_DuplicateCode_001',
      'VOUCHER_Percentage_001',
      'CART_AddToCart_Success_001',
      'CART_AddToCart_OutOfStock_001',
      'CART_AddToCart_ExceedStock_001',
      'CART_AddToCart_Guest_001',
      'CART_AddToCart_Duplicate_001',
      'CART_AddToCart_SelectVariant_001'
    )
    Prerequisites = @()
    TestDir = 'Group06_23130335_DoQuangToan'
  }
}

$aliases = @{
  CART_AddToCart_VariantSelected_001 = 'CART_AddToCart_SelectVariant_001'
}

foreach ($groupName in $groups.Keys) {
  $groups[$groupName].AllIds = @(
    $groups[$groupName].Cases
    $groups[$groupName].Prerequisites
  ) | Select-Object -Unique
}

$dependencies = @{
  'ARTICLE_MGT_List-4' = @('ARTICLE_MGT_List-1')
  'ARTICLE_MGT_Comment-6' = @('ARTICLE_MGT_Detail-1')
  'WISHLIST_Add-3' = @('WISHLIST_Add-2')
  'WISHLIST_View-4' = @('WISHLIST_Add-4')
  'WISHLIST_Move-1' = @('WISHLIST_View-4')
  'WISHLIST_DB-1' = @('WISHLIST_Add-4')
  'USER_MGT_List-2' = @('USER_MGT_List-1')
  'USER_MGT_Add-2' = @('USER_MGT_Add-1')
  'USER_MGT_Add-4' = @('USER_MGT_Add-1')
  'USER_MGT_Add-6' = @('USER_MGT_Add-1')
}

if ($Case) {
  $requestedCases = @(
    foreach ($value in $Case) {
      foreach ($id in $value.Split(',')) {
        $normalized = $id.Trim()
        if ($normalized) {
          if ($aliases.ContainsKey($normalized)) {
            $aliases[$normalized]
          } else {
            $normalized
          }
        }
      }
    }
  ) | Select-Object -Unique

  if (-not $requestedCases) {
    throw 'At least one test case ID must be provided with -Case.'
  }

  $ownerNames = @(
    foreach ($caseId in $requestedCases) {
      $owners = @(
        foreach ($groupName in $groups.Keys) {
          if ($groups[$groupName].AllIds -contains $caseId) {
            $groupName
          }
        }
      )
      if (-not $owners) {
        throw "Unknown test case ID '$caseId'. Use -List with a member to see available IDs."
      }
      if ($owners.Count -gt 1) {
        throw "Test case ID '$caseId' is ambiguous. Specify -Member."
      }
      $owners[0]
    }
  ) | Select-Object -Unique

  if ($Member -and $Member -ne 'All' -and -not ($ownerNames -contains $Member)) {
    throw "The requested test case does not belong to member '$Member'."
  }
  if ($Member -eq 'All' -and $ownerNames.Count -gt 1) {
    $selectedNames = $ownerNames
  } elseif ($Member -and $Member -ne 'All') {
    $selectedNames = @($Member)
  } else {
    $selectedNames = $ownerNames
  }

  $caseIds = [System.Collections.Generic.List[string]]::new()
  $addWithDependencies = $null
  $addWithDependencies = {
    param([string]$Id)
    if ($caseIds.Contains($Id)) {
      return
    }
    $caseIds.Add($Id)
    foreach ($prerequisite in ($dependencies[$Id] | Where-Object { $_ })) {
      & $addWithDependencies $prerequisite
    }
  }
  foreach ($caseId in $requestedCases) {
    & $addWithDependencies $caseId
  }

  foreach ($caseId in @($caseIds)) {
    $foundOwner = $false
    foreach ($groupName in $selectedNames) {
      if ($groups[$groupName].AllIds -contains $caseId) {
        $foundOwner = $true
      }
    }
    if (-not $foundOwner) {
      throw "Prerequisite '$caseId' is not configured for the selected member."
    }
  }
} elseif ($Member) {
  if ($Member -eq 'All') {
    $selectedNames = @($groups.Keys)
  } else {
    $selectedNames = @($Member)
  }
  $caseIds = @(
    foreach ($groupName in $selectedNames) {
      $groups[$groupName].Cases
      $groups[$groupName].Prerequisites
    }
  ) | Select-Object -Unique
} else {
  throw 'Specify -Member to run a member suite or -Case to run selected test case IDs.'
}

$selectedGroups = @($selectedNames | ForEach-Object { $groups[$_] })
$testDirs = @($selectedGroups | ForEach-Object { $_.TestDir }) | Select-Object -Unique

$grepParts = @(
  foreach ($caseId in $caseIds) {
    if ($caseId.StartsWith('ARTICLE_MGT_') -or $caseId.StartsWith('WISHLIST_')) {
      '\[' + $caseId + '\]'
    } else {
      "$caseId(?=\s|:)"
    }
  }
)
$grep = '(?:' + ($grepParts -join '|') + ')'

$repoRoot = (Resolve-Path (Join-Path $PSScriptRoot '..\..')).Path
Push-Location $repoRoot
try {
  $playwrightArgs = @(
    'playwright',
    'test',
    '--config=playwright.config.ts',
    '--grep',
    $grep
  ) + $testDirs

  if ($List) {
    $playwrightArgs += '--list'
  }

  & npx @playwrightArgs
  $result = $LASTEXITCODE
} finally {
  Pop-Location
}

if ($null -eq $result) {
  exit 1
}
exit $result
