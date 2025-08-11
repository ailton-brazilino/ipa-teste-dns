#!/bin/bash
# Script para validar as entradas de DNS para o bom funcionamento do IDM
# Autor: Ailton dos Santos Brazilino Junior
# Os dados das variaveis podem ser substituidos de acordo com o dominio desejado
#
#
#
#
DOMAIN="bancoamazonia.sa"
IDM_SUBDOMAIN="idm.${DOMAIN}"
OK_ICON="✅"
FAIL_ICON="❌"

# Lista de registros DNS a testar
declare -A DNS_TESTS=(
  ["_kerberos._tcp.Default-First-Site-Name.dc._msdcs.$IDM_SUBDOMAIN"]="SRV"
  ["_kerberos-master._tcp.Default-First-Site-Name.dc._msdcs.$IDM_SUBDOMAIN"]="SRV"
  ["_kerberos-master._udp.Default-First-Site-Name.dc._msdcs.$IDM_SUBDOMAIN"]="SRV"
  ["_kerberos._tcp.Default-First-Site-Name.dc._msdcs.$IDM_SUBDOMAIN"]="SRV"
  ["_kerberos._tcp.Default-First-Site-Name.dc._msdcs.$IDM_SUBDOMAIN"]="SRV"
  ["_kerberos._udp.Default-First-Site-Name.dc._msdcs.$IDM_SUBDOMAIN"]="SRV"
  ["_kerberos._udp.Default-First-Site-Name.dc._msdcs.$IDM_SUBDOMAIN"]="SRV"
  ["_kerberos.$IDM_SUBDOMAIN"]="TXT"
  ["_kerberos.$IDM_SUBDOMAIN"]="URI"
  ["_kpasswd._tcp.$IDM_SUBDOMAIN"]="SRV"
  ["_kpasswd._udp.$IDM_SUBDOMAIN"]="SRV"
  ["_kpasswd.$IDM_SUBDOMAIN"]="URI"
  ["_ldap._tcp.Default-First-Site-Name.dc._msdcs.$IDM_SUBDOMAIN"]="SRV"
  ["_ldap._tcp.Default-First-Site-Name.dc._msdcs.$IDM_SUBDOMAIN"]="SRV"
  ["_ldap._tcp.Default-First-Site-Name.dc._msdcs.$IDM_SUBDOMAIN"]="SRV"
  ["ipa-ca.$IDM_SUBDOMAIN"]="A"
  ["ipa1.$IDM_SUBDOMAIN"]="A"
  ["ipa2.$IDM_SUBDOMAIN"]="A"
)


echo "Testando registros DNS do domínio $DOMAIN..."
echo

for NAME in "${!DNS_TESTS[@]}"; do
  TYPE=${DNS_TESTS[$NAME]}
  OUTPUT=$(dig +short "$NAME" "$TYPE")

  if [[ -n "$OUTPUT" ]]; then
    echo -e "$OK_ICON [$TYPE] $NAME"
    echo "$OUTPUT" | sed 's/^/    /'
  else
    echo -e "$FAIL_ICON [$TYPE] $NAME - NENHUM RESULTADO"
  fi

  echo
done
