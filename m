Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734716;
	b=ovlftb6Un5KONb35AHoAZckzo1PnYEUfqDrl62Uacf1PbKQCKtX3FJNkH2CF6wI7Wx5M
	 U0+/M7F/jPWol7V1Q+ZvBPui3EtqwNcCt8A1P6bMxdoOVhLAXUm1VzpKXVTzmj5T4KnNT
	 Y6AV5z2EzvDgJdplPXylzYN7WC7zs8pLXXAuF29mhmBNgRx9yV2CoQ2nyYLedHq13C9Xw
	 lxDlumGlpj1e4OFeGQrir+Y7h25W3ZbJfKRE2fgwZHZr4FZ8W6XJ+C2Qb4rtkYSJPbgXY
	 VM6eVfXoIYLI9mXTTxGG0YURJP95kwYk0ecktBxjqjM39Mww2RQ8xlXGD1w5IK2GtXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734716;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2cduoffs/ytgrZ+jVJvNFCD72aucEWSMi8o+yTBkmvc=;
	b=0rlKZT2dIxfO3lJGXVfd84x0QBsYX+7/H/EqBEvey4ekaQprI03j+nRmDx2WGBIZMyQi
	 AfzY6W16pwoKYfIMAl9yM4JJIFvhB6HV7scAZnPiACgY4/u/frAj7aK9Wp94d5Y4RTZdE
	 M2zMYZCl+Fka/8Ej1144mjhXlU/QkR17pYoqZ4v9C8X9ZgGr+ZgE8TLTRYWqnaVbf85H2
	 F6xSbQF6VHEkK7zW11+ESwZt8Ayq8Six+lz6tpADt+r7lVlR1kGqqHNW+jUc9MWGHImxj
	 9vop5LwyLkXeSRJwnPNktHXc6bfWOPAFCb0qyz6gl02XAoukFSBtvwLKDP/VSQmTOOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IfBMEZo8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F198E606A684
	for <keyrings@vger.kernel.org>; Tue,  8 Dec 2026 12:58:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IfBMEZo8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB5DF1F00A24;
	Tue,  8 Dec 2026 12:58:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796734715;
	bh=2cduoffs/ytgrZ+jVJvNFCD72aucEWSMi8o+yTBkmvc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IfBMEZo8QTA9IvFnBqLrUEMmQKlOwYrT//+B9V5p54WjWy/KmWVPgfmNK4z8i0MmK
	 YHrgohCdaOHtcO56c53qV7yAIe1vdEAcd8KJrh4P8wtPYQKK041tQBpY3DeC7XPyQZ
	 xXivjm5HasOy6KMIvmfqg9QF7W0iWOvwUVyBR6GqCsPNmhr8uEi+6vjKdAtzaP3+tt
	 YM8+X1nJKTu7SX9//s0Ncm3H2irbo9mwiZfo5JwDlJfpULTOFzvkKbRORztqEjxHrF
	 fDOqc3b/9uIcHBo2mVvyyofviuRwAHFOG/ih2yNPDkKYR15xTvGwdgWsB3EPx/tcNX
	 tOSvzy4QQ4AHg==
Message-ID: <sashiko-outbox-256555@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 13/15] nvme-fabrics: allow to pass in keyring by name
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hannes Reinecke" <hare@kernel.org>, "Keith Busch" <kbusch@kernel.org>, "Jens
 Axboe" <axboe@kernel.dk>, "Christoph Hellwig" <hch@lst.de>, "Sagi Grimberg" <sagi@grimberg.me>, "Hannes
 Reinecke" <hare@suse.de>, "Chaitanya Kulkarni" <kch@nvidia.com>, "Eric
 Biggers" <ebiggers@kernel.org>, "David Howells" <dhowells@redhat.com>, "Jarkko
 Sakkinen" <jarkko@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Kees
 Cook" <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org
In-Reply-To: <20261208-dhchap-keyring-v4-v8-13-78b559207d47@kernel.org>
References: <20261208-dhchap-keyring-v4-v8-0-78b559207d47@kernel.org>
 <20261208-dhchap-keyring-v4-v8-13-78b559207d47@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 12:58:33 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] nvme-fabrics: built-in fabrics calls modular
  nvme_validate_keyring()
- [Medium] nvme-fabrics: match_int() accepts trailing non-digits on
  keyring=3D%s
- [Medium] nvme-fabrics: request_key() cannot resolve built-in .nvme
  keyring by name
- [Medium] nvme-fabrics: opt_tokens replaces keyring=3D%d and drops
  NVME_TCP_TLS guard
- [Medium] nvme-keyring: nvme_validate_keyring() omits key_is_positive()
  check
- [Low] nvme-fabrics: nvmf_parse_options() masks request_key() errors as
  -EINVAL
--

commit 9d5ffedd9f699454bee5d76e4d3ecc45a98bec36
Author: Hannes Reinecke <hare@kernel.org>

nvme-fabrics: allow to pass in keyring by name

This commit adds nvme_validate_keyring() and updates nvmf_parse_options() to
accept a keyring name via request_key() in addition to a numeric serial,
moving NVMF_OPT_KEYRING from CONFIG_NVME_TCP_TLS to CONFIG_NVME_KEYRING.

> diff --git a/drivers/nvme/common/keyring.c b/drivers/nvme/common/keyring.c
> index 7b6d6bb0c18e9..e1d55eec5107e 100644
> --- a/drivers/nvme/common/keyring.c
> +++ b/drivers/nvme/common/keyring.c
> @@ -216,6 +216,21 @@ struct key *nvme_dhchap_psk_create(const char *data,=
 size_t data_len)
>  }
>  EXPORT_SYMBOL_GPL(nvme_dhchap_psk_create);
> =20
> +int nvme_validate_keyring(struct key *key)
> +{
> +	int ret;
> +
> +	if (!key)
> +		return -ENOKEY;
> +	down_read(&key->sem);
> +	ret =3D key_validate(key);
> +	if (!ret && key->type !=3D &key_type_keyring)
> +		ret =3D -EKEYREJECTED;
> +	up_read(&key->sem);
> +	return ret;
> +}
> +EXPORT_SYMBOL_GPL(nvme_validate_keyring);

[Severity: Medium]
Can nvme_validate_keyring() accept a KEY_IS_UNINSTANTIATED keyring?

nvmf_parse_keyring() calls key_lookup() directly rather than
lookup_user_key(), and key_validate() only checks flags and expiry without
verifying key_is_positive(key).  Because key_alloc() publishes the keyring
in key_serial_tree before keyring_instantiate() runs, a concurrent caller
can store an uninstantiated keyring in opts->keyring:

CPU0                              CPU1
keyring_alloc() / sys_add_key()
  key_alloc()
  key_alloc_serial()
                                  nvmf_parse_keyring()
                                    key_lookup()
                                    nvme_validate_keyring()
                                  nvme_tls_psk_refresh()
                                    key_create_or_update()
  keyring_instantiate()
    assoc_array_init()  <-- races and overwrites keyring->keys.root

If instantiation instead fails, key_gc_unused_keys() skips
keyring_destroy() for non-positive keys, permanently leaking the inserted
assoc_array nodes and linked PSK keys.  Checking key_is_positive(key) here
would prevent both outcomes.

> diff --git a/drivers/nvme/host/fabrics.c b/drivers/nvme/host/fabrics.c
> index 0dd7e5fd0711e..a7023c429718b 100644
> --- a/drivers/nvme/host/fabrics.c
> +++ b/drivers/nvme/host/fabrics.c
> @@ -684,6 +684,24 @@ static struct key *nvmf_parse_key(int key_id)
>  	return key;
>  }
> =20
> +#if IS_ENABLED(CONFIG_NVME_KEYRING)
> +static struct key *nvmf_parse_keyring(int keyring_id)
> +{
> +	struct key *key;
> +	int ret;
> +
> +	key =3D key_lookup(keyring_id);
> +	if (IS_ERR(key))
> +		return ERR_CAST(key);
> +	ret =3D nvme_validate_keyring(key);
> +	if (ret) {
> +		key_put(key);
> +		return ERR_PTR(ret);
> +	}
> +	return key;
> +}
> +#endif

[Severity: High]
Will vmlinux fail to link when CONFIG_NVME_FABRICS=3Dy and
CONFIG_NVME_KEYRING=3Dm?

NVME_FABRICS only selects NVME_KEYRING if NVME_TCP_TLS is enabled.  With
CONFIG_NVME_FABRICS=3Dy, CONFIG_NVME_TCP_TLS=3Dn, CONFIG_NVME_TARGET=3Dm, a=
nd
CONFIG_NVME_TARGET_AUTH=3Dy, Kconfig sets CONFIG_NVME_KEYRING=3Dm while
IS_ENABLED(CONFIG_NVME_KEYRING) evaluates to true in both fabrics.c and
include/linux/nvme-keyring.h, leaving built-in fabrics.o with an undefined
reference to modular nvme_validate_keyring().

Using IS_REACHABLE(CONFIG_NVME_KEYRING) or selecting NVME_KEYRING from
NVME_FABRICS in Kconfig avoids the link failure.

> @@ -705,8 +723,10 @@ static const match_table_t opt_tokens =3D {
>  	{ NVMF_OPT_NR_WRITE_QUEUES,	"nr_write_queues=3D%d"	},
>  	{ NVMF_OPT_NR_POLL_QUEUES,	"nr_poll_queues=3D%d"	},
>  	{ NVMF_OPT_TOS,			"tos=3D%d"		},
> +#if IS_ENABLED(CONFIG_NVME_KEYRING)
> +	{ NVMF_OPT_KEYRING,		"keyring=3D%s"		},
> +#endif
>  #ifdef CONFIG_NVME_TCP_TLS
> -	{ NVMF_OPT_KEYRING,		"keyring=3D%d"		},
>  	{ NVMF_OPT_TLS_KEY,		"tls_key=3D%d"		},
>  #endif

[Severity: Medium]
Does replacing "keyring=3D%d" with "keyring=3D%s" break userspace option
discovery on /dev/nvme-fabrics?

__nvmf_concat_opt_tokens() emits each opt_tokens pattern verbatim, so
tools checking /dev/nvme-fabrics for "keyring=3D%d" will no longer match
even though integer serial numbers are still accepted.

In addition, moving NVMF_OPT_KEYRING out of CONFIG_NVME_TCP_TLS advertises
"keyring=3D%s" when CONFIG_NVME_TCP_TLS=3Dn even though every consumer of
ctrl->opts->keyring still requires CONFIG_NVME_TCP_TLS (DH-HMAC-CHAP
hardcodes nvme_keyring_id()).  Because nvme_tcp_transport.allowed_opts
unconditionally includes NVMF_OPT_KEYRING while NVMF_ALLOWED_OPTS omits
it, TCP silently accepts and ignores keyring=3D when TLS is disabled while
other transports reject it.

> @@ -1001,17 +1021,28 @@ static int nvmf_parse_options(struct nvmf_ctrl_op=
tions *opts,
>  			opts->tos =3D token;
>  			break;
>  		case NVMF_OPT_KEYRING:
> -			if (match_int(args, &key_id) || key_id <=3D 0) {
> -				ret =3D -EINVAL;
> +#if IS_ENABLED(CONFIG_NVME_KEYRING)
> +			p =3D match_strdup(args);
> +			if (!p) {
> +				ret =3D -ENOMEM;
>  				goto out;
>  			}
> -			key =3D nvmf_parse_key(key_id);
> +			key =3D request_key(&key_type_keyring, p, NULL);

[Severity: Medium]
Can request_key() resolve the built-in ".nvme" keyring by name?

nvme_keyring_init() creates ".nvme" with a NULL destination keyring, and
keyring_publish_name() skips names starting with '.', so it is not linked
into any process or session keyring searched by request_key().  Passing
keyring=3D.nvme (the exact name reported by tls_keyring_show() in sysfs),
or a custom keyring linked only into ".nvme", fails unless userspace first
links it into its session keyring by serial number.

> +			kfree(p);
>  			if (IS_ERR(key)) {
> -				ret =3D PTR_ERR(key);
> -				goto out;
> +				if (match_int(args, &key_id) || key_id <=3D 0) {

[Severity: Medium]
Will match_int() silently accept trailing non-digits now that opt_tokens
uses "keyring=3D%s"?

match_int() delegates to match_number() -> simple_strtol() without
checking that *endp =3D=3D '\0'.  If request_key() fails on a keyring name
starting with a positive integer (such as "12345_nvme"), match_int()
parses the leading digits and passes 12345 to nvmf_parse_keyring(), which
can bind opts->keyring to an unrelated keyring with that serial instead of
failing with -EINVAL.  Calling kstrtoint(p, 0, &key_id) before kfree(p)
rejects trailing characters.

> +					ret =3D -EINVAL;
> +					goto out;
> +				}

[Severity: Low]
Should this propagate PTR_ERR(key) instead of overwriting it with -EINVAL
when match_int() fails?

When request_key() fails on a non-numeric keyring name with -ENOKEY,
-EKEYREVOKED, or -EACCES, match_int() fails and the actual error is masked
as -EINVAL, making a missing or revoked keyring indistinguishable from
invalid syntax and inconsistent with the serial-number path below.
Propagating PTR_ERR(key) on match_int() failure while keeping -EINVAL for
key_id <=3D 0 preserves serial-number fallback compatibility.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-dhchap-key=
ring-v4-v8-0-78b559207d47@kernel.org?part=3D13
