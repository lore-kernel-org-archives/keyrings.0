Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796733631;
	b=kdQnM6rlTLzR7HKqC23Vlv+UCO7cYEDfc7qg0H8PEr0jbhXKAIkagWT8yl+Ao9N3rWJe
	 DU/34VvpH1Jq0+bYz4+YvoOIvslqIji8mk8W/7G7P3ollsqvF3pLBsQeOhlAgInp8h/FV
	 Sg3fPRVGxLU9bNfmmm0q6yZpu/lENUB9ZvpZsSt0XahGqg61WBG/PL++OWBfBLp2G/KXp
	 N1v5tZhjHTedQ6WgvZkhL2utB7Ddb5dGgmb121jQU4WXaZ8NPumokmA6b/ZUwDo+Cz5Aw
	 pImSqYV2fByNuXqYs2dAPQR/wQLXfGWaHJHiz7k/sD4SFFeoUtXbBO3aSdT2zIx+TIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796733631;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nzIgApFthVboch48GzXwZm+nT1iTF442QB6IppHbhNI=;
	b=vmPQTVdEYKZ9GHDiL9ESAnN+wABY9tOtkDGO9m2MURchIIHlmvZ+5SgFdO1mRPasVK2A
	 VxgDtQ5nMoFsMSWcXKkCbG9eNOy/K0FBZWL1r4NsTB25jFN576zW3dVXw+Vl3hm2AEfUA
	 HqHYQBdUKZePqXRhzJdzccc7QFRGr0gG4r7UXj+d0PfE8qrN/AkZaHizSndCHVAHzdRMC
	 +a8e1NQUGOIsgbgZXRw1rPOF1KigP7THifJ13Mm9fMSEqjx+oRplynjcCCzkf3JWjuPD8
	 8U1SLgpR6CUzPWHim/rFV+uoMM9JT4WR2prezqoMfsMtcp+lT5EYbA1VNdPYhX/C3lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KGRbS0i+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3018606A31D
	for <keyrings@vger.kernel.org>; Tue,  8 Dec 2026 12:40:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KGRbS0i+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB6E71F0092B;
	Tue,  8 Dec 2026 12:40:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796733630;
	bh=nzIgApFthVboch48GzXwZm+nT1iTF442QB6IppHbhNI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KGRbS0i+cbVOgk6XJN721xVWLwfDHBhdxjD18MAj72TUqV0k+RXgsb/WSWWQZRcZc
	 QvWjt5y9VP5/29roiEVNjkH72MTGsEfQGzOyFrdbSHNCoet8Jx5pDqn5iAQIUKrT71
	 a2jbo2lzjTC5WBc1SvDKVohEnf7lBEPITwY0Bf7qJEzKwDmBFYBRi5AsXN0jAN6fob
	 vnPKaJbd5W8BUqIWJl/W2K27w8NOd81cQDRsrhlBbVj1a8tN22MPTOMJbhkZdP4oa7
	 8XCqpAaNE5n66M9hhz5WdHeJ0W0lRVOKFrPlGvwopyKMSTMSDF1kX/FI2YeSEQIMcM
	 0IeE0BcWpXLOQ==
Message-ID: <sashiko-outbox-256484@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 06/15] nvme-keyring: add 'dhchap' key type
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hannes Reinecke" <hare@kernel.org>, "Keith Busch" <kbusch@kernel.org>, "Jens
 Axboe" <axboe@kernel.dk>, "Christoph Hellwig" <hch@lst.de>, "Sagi Grimberg" <sagi@grimberg.me>, "Hannes
 Reinecke" <hare@suse.de>, "Chaitanya Kulkarni" <kch@nvidia.com>, "Eric
 Biggers" <ebiggers@kernel.org>, "David Howells" <dhowells@redhat.com>, "Jarkko
 Sakkinen" <jarkko@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Kees
 Cook" <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org
In-Reply-To: <20261208-dhchap-keyring-v4-v8-6-78b559207d47@kernel.org>
References: <20261208-dhchap-keyring-v4-v8-0-78b559207d47@kernel.org>
 <20261208-dhchap-keyring-v4-v8-6-78b559207d47@kernel.org>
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
Date: Tue, 08 Dec 2026 12:40:29 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] nvme-keyring: KEY_TYPE_NET_DOMAIN causes NULL deref when
  CONFIG_NET=3Dn
- [Medium] nvme-keyring: user_update() reserves raw datalen instead of
  quotalen
- [Medium] nvme-keyring: %lu format mismatch for size_t in
  nvme_dhchap_psk_preparse()
- [Low] nvme-keyring: wrong filename keytype-dhchap.c in MAINTAINERS
- [Low] nvme-keyring: inverted kernel-doc for
  nvme_dhchap_encoded_key_size()
--

commit b88b2e1c1f7c086a944cd0ad04cdf638773edeb2
Author: Hannes Reinecke <hare@kernel.org>

nvme-keyring: add 'dhchap' key type

This commit adds a standalone 'dhchap' key type module for storing
DH-HMAC-CHAP secret keys using a user-type compatible payload with a
base64-encoded read callback.

> diff --git a/MAINTAINERS b/MAINTAINERS
> index c69ba4d35d7f3..7f46345640169 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -20052,6 +20052,7 @@ L:	linux-nvme@lists.infradead.org
>  S:	Supported
>  F:	drivers/nvme/common/auth.c
>  F:	drivers/nvme/common/keyring.c
> +F:	drivers/nvme/common/keytype-dhchap.c

[Severity: Low]
The file added by this patch is drivers/nvme/common/keytype_dhchap.c with
an underscore rather than a hyphen, so this entry will not match it.

> diff --git a/drivers/nvme/common/keytype_dhchap.c b/drivers/nvme/common/k=
eytype_dhchap.c
> new file mode 100644
> index 0000000000000..8d00f2f754303
> --- /dev/null
> +++ b/drivers/nvme/common/keytype_dhchap.c

[ ... ]

> +	/* Limit the maximum size of a key to 1k to avoid overflow */
> +	if (!prep->data || prep->datalen < 10 || prep->datalen > 1024) {
> +		pr_debug("%s: Invalid key data length %lu",
> +			 __func__, prep->datalen);
> +		goto out_err;
> +	}

[Severity: Medium]
Should %lu be %zu here?  prep->datalen has type size_t, so %lu triggers a
-Wformat warning (and breaks CONFIG_WERROR=3Dy builds) on 32-bit
architectures.  The format string is also missing a trailing newline.

[ ... ]

> +/**
> + * nvme_dhchap_encoded_key_size - Size of the base64-encoded key
> + * @size: size of the decoded key
> + *
> + * Returns the expected size of the key after base64 decoding
> + * including 4 bytes of CRC.
> + */
> +static inline int nvme_dhchap_encoded_key_size(int size)

[Severity: Low]
This kernel-doc says "after base64 decoding", but
nvme_dhchap_encoded_key_size() returns the size after base64 encoding.

[ ... ]

> +static struct key_type nvme_dhchap_psk_key_type =3D {
> +	.name           =3D "dhchap",
> +	.flags          =3D KEY_TYPE_NET_DOMAIN,

[Severity: High]
Can KEY_TYPE_NET_DOMAIN cause a NULL pointer dereference when CONFIG_NET
is disabled?

NVME_KEYTYPE_DHCHAP does not depend on NET, and init_nsproxy.net_ns is
NULL when CONFIG_NET=3Dn.  Any add_key("dhchap", ...) then dereferences
current->nsproxy->net_ns->key_domain in key_set_index_key() and oopses.
Either depend on NET in Kconfig or gate the flag on IS_ENABLED(CONFIG_NET).

> +	.preparse       =3D nvme_dhchap_psk_preparse,
> +	.free_preparse  =3D user_free_preparse,
> +	.instantiate    =3D generic_key_instantiate,
> +	.update         =3D user_update,

[Severity: Medium]
Does pairing generic_key_instantiate() with user_update() overcharge key
quota on update?

nvme_dhchap_psk_preparse() sets prep->quotalen to the decoded payload
size (38, 54, or 70 bytes) while prep->datalen stays at the raw input
length (up to 1024 bytes).  generic_key_instantiate() reserves
prep->quotalen, but user_update() reserves prep->datalen.

Updating a key via keyctl(KEYCTL_UPDATE, ...) therefore inflates
key->datalen and quota usage, and can fail with -EDQUOT when rotating a
key in place near the quota limit.  A dedicated update callback reserving
prep->quotalen would keep creation and update consistent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-dhchap-key=
ring-v4-v8-0-78b559207d47@kernel.org?part=3D6
