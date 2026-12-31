Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798746501;
	b=pqy6lQDauSxVEVD4+dAOK9hgBoCEDXZYs2dkD+4/H9kQiSVZKAfZTj6AVqgcaenIe4tX
	 0A+HYrVJzBGgYeiIbgOsRxkj+hgE/uQ0+ny2CxI1u14ywOu7nnemA3D3PvDVoFIv2zcYA
	 CqQVHTVlBwjpHPOxIbDZS5H+RHC1OiKo0ZYM3aRjzsCb9r0/7ARr3UwaEBEr4YZAwK9Nm
	 G7Ba6Oaw2MYlHrJiV4XABrxssDQ023tmm8Db9Vwbh4oqx1hNNEeSRo3JUh/9Hq6a8gb4K
	 xEjZnOLXimfZsg/wmB99Jaj4OH95jDFLSrsFKgZoLtPdMNfiKY430M36mPdiPolOYQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798746501;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wreq83OL11oUIZlR2+8jPz1WG3181YOihOljqySdID0=;
	b=v95NJaLTq+dUCRBb6s3EOIdYmMoeHRHN3/UOULUQAQLb1dquHSCqOcSUsl2TuEJhggV2
	 vF6+ekwsQnAoCJkNKXQY5mSW1symfgPOVN6c2MnJqYQq7nPBFJoox+Fi6b+vgkJTEslRe
	 kOdgTBLKTkzIZCAEJT020UfRM/94xKLgkE1K742oIWlNeGYkVIYdb/tZ/DVh3rkLVb4VL
	 1/92O7jwYK3hLSSFmJ0wC3EYhUYdTjtPsX31Di68u+S9aax8bfNpwBzYHPha0zcyrQMKJ
	 zUbHBnX66XtWQBJxtf6KwhKGkU8edvXiRnV+oPV0K5Zh0fakcJnipoOwUOIVZltTI6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZBmvrzsC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 750D6606A31F
	for <keyrings@vger.kernel.org>; Thu, 31 Dec 2026 19:48:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZBmvrzsC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8BC0F1F000C4;
	Thu, 31 Dec 2026 19:48:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798746501;
	bh=wreq83OL11oUIZlR2+8jPz1WG3181YOihOljqySdID0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZBmvrzsCJSZl7tuhaou5/loEq2MhdAcwow9uVcX5IhNr3735oaRMmmIkVWusRMKZN
	 7+/pu1mH6/mVKXfnTwfITYI5chXNvGPOL6ltTHQWWk6NYUqxcI7Skw1/DYp6y/TWkJ
	 5JUq2XuChJLXB3x52ObWdp1MalSUlO95kDq23XKJQnrurCuUAQ0lBL6KzkLBOUwRcI
	 MecrKWnEVPcSGRWMdTXwLjAqBUNoLzZZIUATE6Ot5jI/2ln43UUZB5jr/SJaZbJmRd
	 GEdiLNuJVHUW5/m7ddruD0of5UVkVY22ymZw2WDM2M046xA6juk/xoQC8esq1+4mh+
	 JGZSFJUhszWHA==
Message-ID: <sashiko-outbox-294187@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] keys, dns: reject dns_resolver keys not
 requested by the kernel
Reply-To: sashiko-reviews@lists.linux.dev
To: "Titouan Ameline de Cadeville" <titouan.ameline@gmail.com>, keyrings@vger.kernel.org, "David
 Howells" <dhowells@redhat.com>, "Jarkko Sakkinen" <jarkko@kernel.org>, "Trond
 Myklebust" <trondmy@kernel.org>, "Anna Schumaker" <anna@kernel.org>, "David
 S . Miller" <davem@davemloft.net>, "Eric Dumazet" <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, "Paolo Abeni" <pabeni@redhat.com>
Cc: "Wang Lei" <wang840925@gmail.com>, "Willem de Bruijn" <willemb@google.com>, "Simon
 Horman" <horms@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Benjamin
 Coddington" <bcodding@hammerspace.com>, "Steve French" <stfrench@microsoft.com>, "Thorsten
 Blum" <blum@kernel.org>, "BINAND Nicolas" <nibi8z@proton.me>, "Chuck Lever" <cel@kernel.org>
In-Reply-To: <20261230194743.427843-2-titouan.ameline@gmail.com>
References: <20261229001646.338502-1-titouan.ameline@gmail.com>
 <20261230194743.427843-1-titouan.ameline@gmail.com>
 <20261230194743.427843-2-titouan.ameline@gmail.com>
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
Date: Thu, 31 Dec 2026 19:48:20 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dns_resolver: double key_put() on register_key_type() failure
--

commit 25659c6bb85d250fa2083cbdac540ba245bdaa10
Author: Titouan Ameline de Cadeville <titouan.ameline@gmail.com>

keys, dns: reject dns_resolver keys not requested by the kernel

This commit adds a vet_description callback to key_type_dns_resolver so
only callers using dns_resolver_cache credentials can create dns_resolver
keys, and publishes dns_resolver_cache before registering the key type.

> diff --git a/net/dns_resolver/dns_key.c b/net/dns_resolver/dns_key.c
> index c12bf47d63636..10a4a8dfa2298 100644
> --- a/net/dns_resolver/dns_key.c
> +++ b/net/dns_resolver/dns_key.c

[ ... ]

> @@ -345,10 +354,6 @@ static int __init init_dns_resolver(void)
>  		goto failed_put_cred;
>  	}
> =20
> -	ret =3D register_key_type(&key_type_dns_resolver);
> -	if (ret < 0)
> -		goto failed_put_key;
> -
>  	/* instruct request_key() to use this special keyring as a cache for
>  	 * the results it looks up */
>  	set_bit(KEY_FLAG_ROOT_CAN_CLEAR, &keyring->flags);
> @@ -356,10 +361,15 @@ static int __init init_dns_resolver(void)
>  	cred->jit_keyring =3D KEY_REQKEY_DEFL_THREAD_KEYRING;
>  	dns_resolver_cache =3D cred;
> =20
> +	ret =3D register_key_type(&key_type_dns_resolver);
> +	if (ret < 0)
> +		goto failed_put_key;
> +
>  	kdebug("DNS resolver keyring: %d\n", key_serial(keyring));
>  	return 0;
> =20
>  failed_put_key:
> +	dns_resolver_cache =3D NULL;
>  	key_put(keyring);
>  failed_put_cred:
>  	put_cred(cred);

[Severity: Medium]
Does this double-put keyring when register_key_type() fails?

cred->thread_keyring =3D keyring now runs before register_key_type(), so cr=
ed
already owns keyring's single reference.  failed_put_key calls
key_put(keyring), and put_cred(cred) -> put_cred_rcu() then puts
cred->thread_keyring again, causing a refcount underflow and use-after-free.

Dropping key_put(keyring) from failed_put_key lets put_cred(cred) release
the keyring once.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230194743.4278=
43-1-titouan.ameline@gmail.com?part=3D1
