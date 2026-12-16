Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423693;
	b=c+PJF67uOGzwOGZpo/kNeuRbr5X0uaty50qJe3GQCX1Oi0W3jMBCQLXDFxgwzRPVgXnN
	 br8KYl+f8vQwS7tX0jLInkmUdUx5ivXqgmApuNBwtXrXiwkqLAixez/G09cb5O3p7L4if
	 tiGWN4xus7zv8gJI+FQn5GDku+TNk3Buk8t9VRiAqX/upJ993yXQkDI2m5iGSdDINVomC
	 6+Ro/DVjSDPjhu+frng/NTiRrxn6xLhmamoLv1GDFV9mnU2MUNJsd6CeZsnBNTnUZBS0+
	 fM9ycnhKU6aYEBMyvcUihW53opxKZ7sFqHHiOXamhGMwH1iAP8OdQxyAB0lrcE/5VWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423693;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=F3qTaUi1jtD8VV+QFbSUMK0v9fjYxuEPsqNml7llNow=;
	b=nISlRFcwmf2WOfZdcIhAzQLcCTJ4HGmLk/jrxRaEVQ/3Go9OJ5S6oiMd4xrsEl7UWgi4
	 Q1BVFiWS1PinotHgybdc6PlTSSxfWwAXtMJ9Nwd/DJhKClzyF/uB5Bpqgjsf02WMeU0ql
	 hgJ5HhSEWlaNtQTycqSxHwk0VnRKs/LbReYaqELA+nJEqowCxZiiFKmbjeqsYOUdDYFgK
	 YWaNmEMfDJw8ESSbO7p8vjlHUDr+9yy69kUA4lfx8Bq/8nhwqwGenG6Gfrv1nFkIC/WF9
	 6AZX8rLUGmvjM9qMaVHUUIkJJxeO38LCVRdl6xd0IWcio8Y0JazrAGW9uF19g5Z2X5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FhOqb87A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45393606A337
	for <keyrings@vger.kernel.org>; Wed, 16 Dec 2026 12:21:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FhOqb87A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1844F1F01566;
	Wed, 16 Dec 2026 12:21:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797423692;
	bh=F3qTaUi1jtD8VV+QFbSUMK0v9fjYxuEPsqNml7llNow=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FhOqb87A61M19hBRgDdpkLXkJSxGGXIRpAag8mzHUsgrWqtIuxyJVQ9Lfha4X5k1H
	 4XYMTZ4MqKxwIlD30QMVpL83z+sHHZrxTRfpW6zojvMr5vItNGwtjpBQo2Hrt4ZYD9
	 wf0IwkNmgqNl9rARnlZDLysmJKDFXnv6QOCwO0nKUWctPrjxrjjLP850EPnbfFBMMt
	 JVJdDuJ9jXIR7D+3KRciw0tzm/PBOXuST9zbWrhUp+37eXsTt0CVqwdB/oZ1Mr4hQW
	 1Sk/H8D/a991kVbsShJLG2e2kW3I+fFQJupUluXy6K/gg1BZs9vOz7br7yh0vpq6zL
	 uhfwI3ofNPh5A==
Message-ID: <sashiko-outbox-273007@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 08/11] nvme-auth: switch to use 'struct key'
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hannes Reinecke" <hare@kernel.org>, "Keith Busch" <kbusch@kernel.org>, "Jens
 Axboe" <axboe@kernel.dk>, "Christoph Hellwig" <hch@lst.de>, "Sagi Grimberg" <sagi@grimberg.me>, "Hannes
 Reinecke" <hare@suse.de>, "Chaitanya Kulkarni" <kch@nvidia.com>, "Eric
 Biggers" <ebiggers@kernel.org>, "David Howells" <dhowells@redhat.com>, "Jarkko
 Sakkinen" <jarkko@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Kees
 Cook" <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org
In-Reply-To: <20261216-dhchap-keyring-v4-v9-8-6fa48550137d@kernel.org>
References: <20261216-dhchap-keyring-v4-v9-0-6fa48550137d@kernel.org>
 <20261216-dhchap-keyring-v4-v9-8-6fa48550137d@kernel.org>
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
Date: Wed, 16 Dec 2026 12:21:31 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] nvme-auth: unmet NET dependency for NVME_KEYTYPE_DHCHAP causes
  NULL deref
- [High] nvme-auth: NULL deref on optional secrets/unwind in
  nvme_auth_init_ctrl()
- [High] nvme-target: NULL dereference in nvmet_setup_auth() via
  key_invalidate()
- [Low] nvme-target: nvme_dhchap_psk_hash() called unlocked under
  AUTH_DEBUG
--

commit f293bffe3c88ad23cb39c3293fb844273fa3b6d3
Author: Hannes Reinecke <hare@kernel.org>

nvme-auth: switch to use 'struct key'

This commit converts NVMe host and target DH-HMAC-CHAP authentication
from the internal struct nvme_dhchap_key representation to the kernel
key subsystem using the dhchap key type, and removes the old key
helpers.

> diff --git a/drivers/nvme/common/Kconfig b/drivers/nvme/common/Kconfig
> index 2531bd1e6e591..e9e4904726afa 100644
> --- a/drivers/nvme/common/Kconfig
> +++ b/drivers/nvme/common/Kconfig
> @@ -24,6 +24,7 @@ config NVME_AUTH
>  	select CRYPTO_DH_RFC7919_GROUPS
>  	select CRYPTO_LIB_SHA256
>  	select CRYPTO_LIB_SHA512
> +	select NVME_KEYTYPE_DHCHAP
> =20
>  config NVME_AUTH_KUNIT_TEST
>  	tristate "KUnit tests for NVMe authentication" if !KUNIT_ALL_TESTS

[Severity: High]
Does selecting NVME_KEYTYPE_DHCHAP here violate its "depends on NET"
dependency when CONFIG_NET is disabled?

NVME_AUTH, NVME_HOST_AUTH, and NVME_TARGET_AUTH do not depend on NET
(for example, drivers/nvme/common/.kunitconfig enables NVME_HOST_AUTH
without NET).  Because nvme_dhchap_psk_key_type sets
KEY_TYPE_NET_DOMAIN, creating a dhchap key on a CONFIG_NET=3Dn kernel
triggers a NULL pointer dereference in key_set_index_key() when
reading current->nsproxy->net_ns->key_domain, since
init_nsproxy.net_ns is NULL.

[ ... ]

> diff --git a/drivers/nvme/host/auth.c b/drivers/nvme/host/auth.c
> index 295e0a9533c89..ebb5031ca5c36 100644
> --- a/drivers/nvme/host/auth.c
> +++ b/drivers/nvme/host/auth.c
> @@ -1038,13 +1038,21 @@ int nvme_auth_init_ctrl(struct nvme_ctrl *ctrl)
>  	INIT_WORK(&ctrl->dhchap_auth_work, nvme_ctrl_auth_work);
>  	if (!ctrl->opts)
>  		return 0;
> -	ret =3D nvme_auth_parse_key(ctrl->opts->dhchap_secret, &ctrl->host_key);
> -	if (ret)
> +	ctrl->host_key =3D nvme_auth_extract_key(ctrl->opts->dhchap_secret,
> +				strlen(ctrl->opts->dhchap_secret));
> +	if (IS_ERR(ctrl->host_key)) {
> +		ret =3D PTR_ERR(ctrl->host_key);
> +		ctrl->host_key =3D NULL;
>  		return ret;
> -	ret =3D nvme_auth_parse_key(ctrl->opts->dhchap_ctrl_secret,
> -				  &ctrl->ctrl_key);
> -	if (ret)
> +	}
> +
> +	ctrl->ctrl_key =3D nvme_auth_extract_key(ctrl->opts->dhchap_ctrl_secret,
> +				strlen(ctrl->opts->dhchap_ctrl_secret));
> +	if (IS_ERR(ctrl->ctrl_key)) {
> +		ret =3D PTR_ERR(ctrl->ctrl_key);
> +		ctrl->ctrl_key =3D NULL;
>  		goto err_free_dhchap_secret;
> +	}
> =20
>  	if (!ctrl->opts->dhchap_secret && !ctrl->opts->dhchap_ctrl_secret)
>  		return 0;
> @@ -1065,10 +1073,12 @@ int nvme_auth_init_ctrl(struct nvme_ctrl *ctrl)
> =20
>  	return 0;
>  err_free_dhchap_ctrl_secret:
> -	nvme_auth_free_key(ctrl->ctrl_key);
> +	key_invalidate(ctrl->ctrl_key);
> +	key_put(ctrl->ctrl_key);
>  	ctrl->ctrl_key =3D NULL;
>  err_free_dhchap_secret:
> -	nvme_auth_free_key(ctrl->host_key);
> +	key_invalidate(ctrl->host_key);
> +	key_put(ctrl->host_key);
>  	ctrl->host_key =3D NULL;
>  	return ret;
>  }

[Severity: High]
Can strlen(ctrl->opts->dhchap_secret) or
strlen(ctrl->opts->dhchap_ctrl_secret) dereference NULL here?

Both options are optional, so any NVMe-oF connection without
DH-HMAC-CHAP secrets (or with unidirectional authentication) crashes
before reaching the NULL check below.

In the error unwind below, key_invalidate() also dereferences NULL
when ctrl->ctrl_key or ctrl->host_key is unset, since unlike key_put()
it accesses key->flags unconditionally.  This is fixed later in the
series by commit "nvme: parse dhchap keys during option parsing", but
breaks git bisect at this commit.

[ ... ]

> diff --git a/drivers/nvme/target/auth.c b/drivers/nvme/target/auth.c
> index 150818d7009d8..d505b357d239c 100644
> --- a/drivers/nvme/target/auth.c
> +++ b/drivers/nvme/target/auth.c

[ ... ]

> @@ -188,42 +191,42 @@ u8 nvmet_setup_auth(struct nvmet_ctrl *ctrl, struct=
 nvmet_sq *sq, bool reset)

[ ... ]

> -	nvme_auth_free_key(ctrl->host_key);
> +	key_invalidate(ctrl->host_key);
> +	key_put(ctrl->host_key);
>  	ctrl->host_key =3D host_key;
> -	nvme_auth_free_key(ctrl->ctrl_key);
> +	key_invalidate(ctrl->ctrl_key);
> +	key_put(ctrl->ctrl_key);
>  	ctrl->ctrl_key =3D ctrl_key;

[Severity: High]
Will key_invalidate() dereference NULL on initial connection or
unidirectional re-authentication?

Unlike key_put(), key_invalidate() does not check for NULL before
accessing key->flags.  During nvmet_alloc_ctrl() ->
nvmet_setup_auth(), both ctrl->host_key and ctrl->ctrl_key are NULL,
causing an immediate NULL pointer dereference on every authenticated
target connection.  This is fixed later in the series by commit
"nvmet-auth: parse dhchap key from configfs attribute", but breaks
git bisect here.

>  	ctrl->shash_id =3D host->dhchap_hash_id;
>  #ifdef CONFIG_NVME_TARGET_AUTH_DEBUG
> -	pr_debug("%s: using hash %s key %*ph\n", __func__,
> -		 ctrl->host_key->hash > 0 ?
> -		 nvme_auth_hmac_name(ctrl->host_key->hash) : "none",
> -		 (int)ctrl->host_key->len, ctrl->host_key->key);
> -	if (ctrl->ctrl_key)
> -		pr_debug("%s: using ctrl hash %s key %*ph\n", __func__,
> -			 ctrl->ctrl_key->hash > 0 ?
> -			 nvme_auth_hmac_name(ctrl->ctrl_key->hash) : "none",
> -			 (int)ctrl->ctrl_key->len, ctrl->ctrl_key->key);
> +	host_hash =3D nvme_dhchap_psk_hash(ctrl->host_key);
> +	pr_debug("%s: using hash %s key %u\n", __func__,
> +		 host_hash > 0 ?
> +		 nvme_auth_hmac_name(host_hash) : "none",
> +		 key_serial(ctrl->host_key));
> +	if (ctrl->ctrl_key) {
> +		ctrl_hash =3D nvme_dhchap_psk_hash(ctrl->ctrl_key);
> +		pr_debug("%s: using ctrl hash %s key %u\n", __func__,
> +			 ctrl_hash > 0 ?
> +			 nvme_auth_hmac_name(ctrl_hash) : "none",
> +			 key_serial(ctrl->ctrl_key));
> +	}
>  #endif

[Severity: Low]
Is nvme_dhchap_psk_hash() called without holding key->sem here?

nvme_dhchap_psk_hash() calls user_key_payload_locked(), which expects
key->sem to be held and the key validated.  Calling it with only
nvmet_config_sem held triggers a lockdep RCU warning under
CONFIG_NVME_TARGET_AUTH_DEBUG and CONFIG_PROVE_RCU, and can read a
NULL or freed payload if the key is concurrently revoked.  This is
fixed later in the series by commit "nvmet-auth: parse dhchap key
from configfs attribute".

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-dhchap-key=
ring-v4-v9-0-6fa48550137d@kernel.org?part=3D8
