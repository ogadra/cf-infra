# cf-infra

Cloudflareにあるogadra.comのDNSレコードをTerraformで管理する

## Requirements

- Cloudflare provider 5.x
- Cloudflare API token
- Nix
- direnv

### API Key

必要な権限は以下の通り

- `Zone:Read`
- `DNS:Edit`

## Development

必要なCLIは`flake.nix`のdevShellで管理

```sh
direnv allow
```

## Structure

- Zone
  - `ogadra.com`をdata sourceとして参照
  - `account_id`は`terraform.tfvars`で管理し、秘匿情報として扱う
- DNS Records
  - 役割別の`records_*.tf`にコミット
  - 各レコードは`cloudflare_dns_record`リソースとして個別に定義

## How to Use

```sh
cp terraform.tfvars.example terraform.tfvars
terraform init
terraform plan
terraform apply
```
