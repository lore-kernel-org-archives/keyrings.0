Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798746503;
	b=cfmTswcVO36w6LyYpQ6Ovd5oGsRSJ722asOlVYD9dDVkMIN9mmJFw/mBYvS3Zxo9Zo4A
	 z9g/n2VlcBAUH8i1H37rKgNkkqjZyrwCylPmk01uNIyRosgG7oSpNI42vgIGWWuenBrfs
	 t2Bqiui4UcF5itZluf5m3ILFtxI9S2J/8seoZgTDZCa7W1qw2hkBddBZZ4Qubjuc1z77c
	 3Shpzv+fnBELXx45a5n6bBGtTnpt7pB/190a/8iekxb+KPJm6rjWhvrzrB29ES4MG9QLB
	 uEUoz4WeftoSnIUqnm+3GudYfd+FUDuMJpOdDP+r3P8rmsu3rYZ8oJgart/6KiD7IxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798746503;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Pzh68m0fbO9Qz9CPGTr83i3lM7pKW5pketi6B6aKNBk=;
	b=ZNUzK+s473PyV4IQj1dr4QUq/Bw+rjQQM+RU91DcO9wio6kEiFBFKVtTFzstCYSD7lVe
	 3qx9HScJibbTBkXgKShlnmSMOEI+Oz2mCnVyp9N/a9/TfWOgguVM/1hCybXe9qGBm9aJ/
	 Ofikmr3HLPWszh3W3uMP0KjLzlv7hHzYTkik+Rq7VV0j89M3ITrM5+RyUkV/vpll0+lC3
	 Pj3C/HG0aipa2pA3Z2xUYTXW64Lw+5/yCP2L2x2Mv2v+tYWsJRi/0/d5x73ude74xJQX4
	 XNL9Vd9/TD++FcsBYYXVB29G1kpBcL0l2TT4iBmh0sms8v4HfOH0iZ8MvznjbQE6rnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f6Z3+YqJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06422606A31F
	for <keyrings@vger.kernel.org>; Thu, 31 Dec 2026 19:48:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f6Z3+YqJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE1EB1F000C4;
	Thu, 31 Dec 2026 19:48:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798746502;
	bh=Pzh68m0fbO9Qz9CPGTr83i3lM7pKW5pketi6B6aKNBk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=f6Z3+YqJ3fLUJfqrGidz+RmPS5121GjQPFgqvzvx8NXNv9dTFIauuYo3qEjIqOcPG
	 xnB6mq2GqqKp5FlSBl+tkQ1dtdd1KfgF7l7ICFsSj1K2ecGcyQxQXFae5LTeLYQizl
	 SdmfDd3NdoFhWj7FYg91g4CbWFBik0sW11bSvmLIvU9cfiEL5anvelBC06d72MO6yN
	 FjC/WrVAnj6JX2gDmNYQrvYMjbsQCaztl/jUWVrxdCzXLD9bMar3SBovld1/wXuNTw
	 W6vgLoEh+lZjaYA95NfEj9FaazRkSZfRL0jPl2E7ebF5CD+O65b0YyibAYAq6RQjHQ
	 t/kaghxsnSH/w==
Message-ID: <sashiko-outbox-294188@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] NFSv4: reject id_resolver keys not requested by
 the idmapper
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
In-Reply-To: <20261230194743.427843-3-titouan.ameline@gmail.com>
References: <20261229001646.338502-1-titouan.ameline@gmail.com>
 <20261230194743.427843-1-titouan.ameline@gmail.com>
 <20261230194743.427843-3-titouan.ameline@gmail.com>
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
Date: Thu, 31 Dec 2026 19:48:21 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] NFSv4: double key_put() on keyring in nfs_idmap_init() error
  path
--

commit 8c74279a19065a6475ec19b313b29f7a083793ba
Author: Titouan Ameline de Cadeville <titouan.ameline@gmail.com>

NFSv4: reject id_resolver keys not requested by the idmapper

This commit adds a vet_description callback to key_type_id_resolver to reje=
ct
keys not requested with the idmapper credentials, and publishes
id_resolver_cache before registering the key types.

> diff --git a/fs/nfs/nfs4idmap.c b/fs/nfs/nfs4idmap.c
> index bc397110d977f..e8a270fc13e8d 100644
> --- a/fs/nfs/nfs4idmap.c
> +++ b/fs/nfs/nfs4idmap.c

[ ... ]

> @@ -217,6 +225,11 @@ int nfs_idmap_init(void)
>  		goto failed_put_cred;
>  	}
> =20
> +	set_bit(KEY_FLAG_ROOT_CAN_CLEAR, &keyring->flags);
> +	cred->thread_keyring =3D keyring;
> +	cred->jit_keyring =3D KEY_REQKEY_DEFL_THREAD_KEYRING;
> +	id_resolver_cache =3D cred;
> +
>  	ret =3D register_key_type(&key_type_id_resolver);
>  	if (ret < 0)
>  		goto failed_put_key;
> @@ -225,15 +238,12 @@ int nfs_idmap_init(void)
>  	if (ret < 0)
>  		goto failed_reg_legacy;
> =20
> -	set_bit(KEY_FLAG_ROOT_CAN_CLEAR, &keyring->flags);
> -	cred->thread_keyring =3D keyring;
> -	cred->jit_keyring =3D KEY_REQKEY_DEFL_THREAD_KEYRING;
> -	id_resolver_cache =3D cred;
>  	return 0;
> =20
>  failed_reg_legacy:
>  	unregister_key_type(&key_type_id_resolver);
>  failed_put_key:
> +	id_resolver_cache =3D NULL;
>  	key_put(keyring);
>  failed_put_cred:
>  	put_cred(cred);

[Severity: Medium]
Does this double-put keyring if either register_key_type() call fails?

cred->thread_keyring now holds the sole reference to keyring before
register_key_type() runs.  On error, failed_put_key calls key_put(keyring)
and falls through to put_cred(cred), which calls key_put(cred->thread_keyri=
ng)
again in put_cred_rcu(), causing a refcount underflow or use-after-free.

Dropping key_put(keyring) at failed_put_key lets put_cred(cred) release
keyring once.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230194743.4278=
43-1-titouan.ameline@gmail.com?part=3D2
