Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439758;
	b=J2A9jPXCJuXl1Hx2oNCX252/73gZRVDv1ZTZRcIOGRlJvwkeBOGJxZwm112t8Rpwf1kM
	 3aiuX/xBAEEJUQUiuWkWIOXMoviTrYTXKQAdzFilINmqAjmGiF+mrR1qAWmKhB5lONOm1
	 hgtMY8JDuqylk7XCgaaIKFJHTxRfHi6WOu+gZ2zOOSg3kE5GjI338vx8OaclvpLSlyKTz
	 rZAS3cRBzVOVQvYhOdOpF6OkSoKVEeNtfV1cWcXL0ZylN2z3eH99l71qjxhWkDnEvVEy2
	 nz2qtDt9qjYQO/uN3KTVv3PaQC4ZI8Qp2VPWOpJlvhhl//15OacasLbsR04WyOnhiRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439758;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Q9FGZ6qfoEP8IETowtnPATPQLOnGnxCci7MiIPfSPyI=;
	b=GJLeKqCOsONqkPrXnDvNfHg3UTf0Oo1TSrue9//DoKrln10O6V4Nk7BGGBPNskd1wjja
	 M3PPy3Ac5KLTC/J9ZexS7OYClFFH3Ayu2exMDj4Fd92nNzOT2dEcpsejBk2Jd/WdWjBGI
	 bEDf5A/EjavTIyZd1Yktb7eidB8DOQSJEIwNeXMrkV/rhCl/aQ8biumzLDatVmQCUGuOo
	 3irNTa1NvYQurg4JvQxlw108I2y/y59Yl90NI3AJxg5deDFR4ArZpKx9gl7QiGFhMcHN1
	 ifjtlTZGlCPJdo81O3CYqdLJUYF7so65oWWj1/yTGrQHb0dteC0QIU9YufEdUpwBC+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cIWYUGmT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1966606A31D
	for <keyrings@vger.kernel.org>; Wed, 16 Dec 2026 16:49:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cIWYUGmT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B65321F00936;
	Wed, 16 Dec 2026 16:49:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797439758;
	bh=Q9FGZ6qfoEP8IETowtnPATPQLOnGnxCci7MiIPfSPyI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cIWYUGmTYLxWazk2RTM3J7njEBVk7zl5Ds0Mfmb51TbECsTDl8K1kNjbz+3MXIkKH
	 qZJoq62m7BMocJWknkom2mmh4D80/+2J3wNhIV2ENUskbllfGCqYiYZd7v6PutZADp
	 weClpNpJfvUYNUcFq/e5y9XX8VzwlcqwzSYmkyIcjgwkgrGL0XiYLK3QsM1oBypyeF
	 Z9tJLBC3sbClHg1z8SBRX1DQp7p/PvckZFcVUNSCf6iYpKE6YCzt2W83mmjfIuI1Ph
	 mmIghWM2NbRdzjtKwmo7oH6kuI/JJ8hKC2hMHLsBegzArQEvlNyD1n13uZGE49zMRy
	 nQJbaNvl93eYw==
Message-ID: <sashiko-outbox-273532@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 03/11] nvme-keyring: drop nvme_tls_psk_revoked()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hannes Reinecke" <hare@kernel.org>, "Keith Busch" <kbusch@kernel.org>, "Jens
 Axboe" <axboe@kernel.dk>, "Christoph Hellwig" <hch@lst.de>, "Sagi Grimberg" <sagi@grimberg.me>, "Hannes
 Reinecke" <hare@suse.de>, "Chaitanya Kulkarni" <kch@nvidia.com>, "Eric
 Biggers" <ebiggers@kernel.org>, "David Howells" <dhowells@redhat.com>, "Jarkko
 Sakkinen" <jarkko@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Kees
 Cook" <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org
In-Reply-To: <20261216-dhchap-keyring-v4-v10-3-2aa8028e00fa@kernel.org>
References: <20261216-dhchap-keyring-v4-v10-0-2aa8028e00fa@kernel.org>
 <20261216-dhchap-keyring-v4-v10-3-2aa8028e00fa@kernel.org>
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
Date: Wed, 16 Dec 2026 16:49:17 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] nvme-keyring: nvme_keyring_validate() omits key_is_positive()
  check
- [Medium] nvme-keyring: missing inline on nvme_keyring_validate() stub
- [Low] nvme-keyring: commit message omits material behavioral changes
  in diff
--

commit 856911fac17ae68b9a4aa0ce910efdda771ceaa6
Author: Hannes Reinecke <hare@kernel.org>

> nvme-keyring: drop nvme_tls_psk_revoked()
>
> Replace nvme_tls_psk_revoked() with the built-in function key_validate()
> and implement nvme_tls_psk_validate_key() to separate lookup from
> validation of TLS PSK keys. With that the original nvme_tls_key_lookup()
> function can be dropped, and callers should key_lookup() followed by
> nvme_tls_psk_validate_key().
> It changes the return values of ->tls_err to carry the actual error
> codes from key validation instead of the generic -ENOKEY.
>
> Signed-off-by: Hannes Reinecke <hare@kernel.org>

[Severity: Low]
Should the commit message mention the other behavioral and API changes
in this patch?

The diff also enforces key->type =3D=3D &nvme_tls_psk_key_type in
nvme_tls_psk_validate_key() and remaps -EKEYEXPIRED to -ENOKEY, adds
nvme_keyring_validate() and nvmf_parse_keyring() to validate
NVMF_OPT_KEYRING against key_type_keyring, and adds -EKEYREVOKED to
nvmf_should_reconnect().

> diff --git a/drivers/nvme/common/keyring.c b/drivers/nvme/common/keyring.c
> index 04dc2f6007f25..cd86cb74d1aad 100644
> --- a/drivers/nvme/common/keyring.c
> +++ b/drivers/nvme/common/keyring.c

[ ... ]

> @@ -246,6 +244,21 @@ key_serial_t nvme_tls_psk_default(struct key *keyrin=
g,
>  }
>  EXPORT_SYMBOL_GPL(nvme_tls_psk_default);
> =20
> +int nvme_keyring_validate(struct key *keyring)
> +{
> +	int ret;
> +
> +	if (IS_ERR_OR_NULL(keyring))
> +		return -ENOKEY;
> +	down_read(&keyring->sem);
> +	ret =3D key_validate(keyring);
> +	if (!ret && keyring->type !=3D &key_type_keyring)
> +		ret =3D -EKEYREJECTED;
> +	up_read(&keyring->sem);
> +	return ret;
> +}
> +EXPORT_SYMBOL_GPL(nvme_keyring_validate);

[Severity: Medium]
Can nvme_keyring_validate() accept an uninstantiated keyring?

nvmf_parse_keyring() looks up the keyring directly via key_lookup(),
which can return a key in KEY_IS_UNINSTANTIATED state, and
key_validate() only checks flags and expiry rather than key->state.

Once stored in opts->keyring, nvme_tls_psk_refresh() can insert PSK
keys into keyring->keys via key_create_or_update().  If instantiation
fails, key_gc_unused_keys() skips keyring_destroy() on non-positive
keys and leaks the assoc_array nodes and key references.

Checking key_is_positive(keyring) avoids both this leak and a data race
if keyring_instantiate() later calls assoc_array_init() without
keyring->sem.

In this patch, nvme_tls_psk_validate_key() has the same omission,
though it is fixed later in commit "nvme-common: Separate out keytype
'psk'".

[ ... ]

> diff --git a/include/linux/nvme-keyring.h b/include/linux/nvme-keyring.h
> index ab8971afa9734..5db12c4de1b07 100644
> --- a/include/linux/nvme-keyring.h
> +++ b/include/linux/nvme-keyring.h

[ ... ]

> @@ -34,9 +35,13 @@ static inline key_serial_t nvme_keyring_id(void)
>  {
>  	return 0;
>  }
> -static inline struct key *nvme_tls_key_lookup(key_serial_t key_id)
> +static inline int nvme_tls_psk_validate_key(struct key *key)
>  {
> -	return ERR_PTR(-ENOTSUPP);
> +	return -EKEYREJECTED;
> +}
> +static int nvme_keyring_validate(struct key *keyring)
> +{
> +	return -EKEYREJECTED;
>  }

[Severity: Medium]
Is inline missing on this stub?  When CONFIG_NVME_KEYRING is disabled,
translation units that include linux/nvme-keyring.h without calling
nvme_keyring_validate() (such as drivers/nvme/host/tcp.c) will emit
-Wunused-function warnings and fail to build under CONFIG_WERROR=3Dy.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-dhchap-key=
ring-v4-v10-0-2aa8028e00fa@kernel.org?part=3D3
