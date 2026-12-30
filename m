Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798589838;
	b=qzbQ/8CnbxFcogOL/uehuDRcyZEycvStseaT25mGy4VnAjySK5w5EzW9bFv/4YdFB7AX
	 5uCcysWUXBGzHlMWqEjsGIUav+SB6uxfHIkB1xkbW/F3rzx732oMq8pXFaVI3bHu8I+2x
	 W9OEj0btIjbQoDZgdz36LD0ca0B1T/6GUTTWeluZJG174D1eugtNj17wihpyv8mSUB+yM
	 5Oacw4iFIrLHteeuZvKnc+el1SOMw8IxoS0LRCtiriYbC1qqXPFUNv7PEJfl7675YiYqS
	 1TJPlpRHmwxmZjpn7Pu8uB76zg6JWRP5zrlOIePM3GhspE7ALYZtrn0/T40qmjv0f1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798589838;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=T9dIIjZHFdRzPOZPwZvsIwNFqluE8+pB778edjdcqXA=;
	b=h4afEm+DW3d40Y2X7qaRwIZ7qmdrqo5JdUrC50RcCh/avaFAPh+FKFSlig5k/5XENc3q
	 qVck5vksP75r+ckqWnkvhcJHG1Mz65DXNgW53U+IQG/mNBK6l4R/Azl5F06XjhTfVo4KB
	 pg7BDk1EWNi6e/GmsTXvMQp+YJ6Prk60L+XnlJlRi2Fmmhk1qXk63QZ5BESr9rmpPgglx
	 BjgKCIjP0YcFD/U5AdWK/o2ZorIIAGTwgf1iGveZNPAciLihD79TLPp5+YA+qoSQTxOzH
	 Y7XRWB9UznzHukowiNG78UxxAJROzbyiR7jB4qT8Z5gN82ixsIVMNH3rkhyv0i6qa9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eOABhgy9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C96D606A31F
	for <keyrings@vger.kernel.org>; Wed, 30 Dec 2026 00:17:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eOABhgy9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E66E1F000D9;
	Wed, 30 Dec 2026 00:17:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798589837;
	bh=T9dIIjZHFdRzPOZPwZvsIwNFqluE8+pB778edjdcqXA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eOABhgy9nAdav7QpQGOTVrQCdV0MR6cqocHSmLQfGVuf6oIUEfNxZryuiWOadkBli
	 2/uKNnCOCkRoEieBbrsLy2x7ZViMTKyU/A02LQvUT8i6X3KCynDty4gmoXR+pgq0wK
	 k1DBS9fWWsmfbdG98THurx4PE0LFpx7KYcg9qRRl50LiGwRI5ZC9Wh6/7txSz1isLb
	 wR2hCgm+fuHTHRKAzhsLLpn2TsOyBgmXCb3PWW9DMev180e0ddCjulCgOxbx0IJyP9
	 wpM9AqDpeW2MjS5PGv06myRFPfmFXIu+FxAfFYfAbKuwSXFnkoTCw01RY0u6C7UYqx
	 u2hT4/41NpuCA==
Message-ID: <sashiko-outbox-292187@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] keys, dns: reject dns_resolver keys not
 requested by the kernel
Reply-To: sashiko-reviews@lists.linux.dev
To: "Titouan Ameline de Cadeville" <titouan.ameline@gmail.com>, "David
 Howells" <dhowells@redhat.com>, "Jarkko Sakkinen" <jarkko@kernel.org>, "Trond
 Myklebust" <trondmy@kernel.org>, "Anna Schumaker" <anna@kernel.org>
Cc: "Steve French" <sfrench@us.ibm.com>, "Jeff Layton" <jlayton@kernel.org>, "Wang
 Lei" <wang840925@gmail.com>, "Bryan Schumaker" <bjschuma@netapp.com>, "Benjamin
 Coddington" <bcodding@hammerspace.com>, "Thorsten Blum" <blum@kernel.org>, "Tim
 Bird" <tim.bird@sony.com>, "Yingjie Wang" <x-professor@outlook.com>, keyrings@vger.kernel.org, "BINAND
 Nicolas" <nibi8z@proton.me>, "Chuck Lever" <cel@kernel.org>
In-Reply-To: <20261229001646.338502-1-titouan.ameline@gmail.com>
References: <20261229000331.333645-1-titouan.ameline@gmail.com>
 <20261229001646.338502-1-titouan.ameline@gmail.com>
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
Date: Wed, 30 Dec 2026 00:17:16 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dns_resolver: data race on dns_resolver_cache in
  init_dns_resolver()
--

commit f932141b25f5cdba0313fa39a73d68afcf78bccb
Author: Titouan Ameline de Cadeville <titouan.ameline@gmail.com>

keys, dns: reject dns_resolver keys not requested by the kernel

This commit adds a ->vet_description() callback to key_type_dns_resolver
so that only callers using the kernel's dns_resolver_cache credentials
can create dns_resolver keys.

> diff --git a/net/dns_resolver/dns_key.c b/net/dns_resolver/dns_key.c
> index c12bf47d63636..68def1b7596e2 100644
> --- a/net/dns_resolver/dns_key.c
> +++ b/net/dns_resolver/dns_key.c

[ ... ]

> @@ -34,6 +35,13 @@ const struct cred *dns_resolver_cache;
> =20
>  #define	DNS_ERRORNO_OPTION	"dnserror"
> =20
> +static int dns_resolver_vet_description(const char *description)
> +{
> +	if (current_cred() !=3D dns_resolver_cache)
> +		return -EPERM;
> +	return 0;
> +}

[Severity: Low]
Can dns_resolver_vet_description() race with init_dns_resolver() on
dns_resolver_cache during module load?

init_dns_resolver() calls register_key_type(&key_type_dns_resolver)
before assigning dns_resolver_cache =3D cred.  When CONFIG_DNS_RESOLVER=3Dm,
a concurrent add_key(2) can invoke dns_resolver_vet_description() as
soon as register_key_type() releases key_types_sem:

CPU0 (modprobe)                   CPU1 (userspace)
init_dns_resolver()
  register_key_type(...)
    up_write(&key_types_sem)
                                  add_key()
                                    key_create_or_update()
                                      dns_resolver_vet_description()
  dns_resolver_cache =3D cred;            current_cred() !=3D dns_resolver_=
cache
                                        <-- data race

Because dns_resolver_vet_description() only compares the pointer without
dereferencing it, both NULL and cred evaluate to -EPERM without crashing
or bypassing the check, so the impact is a KCSAN data race.

Setting dns_resolver_cache =3D cred (along with the cred keyring fields)
before register_key_type() and clearing it on error would order the
store before publishing the key type.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229001646.3385=
02-1-titouan.ameline@gmail.com?part=3D1
