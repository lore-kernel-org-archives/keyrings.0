Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798589839;
	b=XtVFcDoHuHse0+oDFCHGCiqMVlDaJVjrFcdt094B4/HZpyjgFt7RUyLDMBakmny85L/I
	 veRzmUxUqne6C6quTBwnavhsSg2tHOJHdf9WIpG43NTsD48dYlFCRssYSjARIcgirBi4G
	 nF4Lc68Zl/2uncaSkoPC9Sh/qnyf7Lil2ZSRyIzRG95gB33BOS6dFIDzH3SVrPKZOKVzR
	 IFj17szlVaBsxhitXzlpgXg5esWHt2vWGncHHpxJ26ZYc8Z0Lxsj2IrzZAPalBFHMUrz3
	 o1UX4SWONDqdfpBdZUaKWsC28lIV8vk56qFtwa3eiUheGjOjpG5qoaVQqACN3GblRCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798589839;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Iw7z0cH3eHjDPRIKxwfj3chfsgjCkvP7/QPrwbXSRWg=;
	b=j3mGP8HyYd4L/0/813uBYsW7Qa7RyR6kxagVXxGGLGiDpN+0wx65YCGxaUcjBpqGJWut
	 R4gemicoFjGvw5iT+TDXnFAk56CrLxkV/z6wgRubp5OIpnYZwFLcoPdtZPMUIgigy50wZ
	 SBcVn3WDIeLzNCBW0JaCvg2lGcBkRRF4VkGoFAKECvmYbJqvjmOPIOhiTTqNTcBFmmcw6
	 G0k1MY5DcGw7qpMltBxtqOzGWGCeNvlB2nw3gUirA6rif0KrtzAJDssVA2iuAVjGkDvwQ
	 08DabhBCY2En+BEZJkE7enlyPYEJ1Y96HUH6Kfe283MJJQNP/9eAubD8gwJKJPH6JKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KdF5k5jl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 847FE606A31F
	for <keyrings@vger.kernel.org>; Wed, 30 Dec 2026 00:17:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KdF5k5jl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 595031F000D9;
	Wed, 30 Dec 2026 00:17:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798589839;
	bh=Iw7z0cH3eHjDPRIKxwfj3chfsgjCkvP7/QPrwbXSRWg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KdF5k5jlg1ArS3LPJnhtSmDlIxmXnuqLxIT50+bnYqi1oVFj+gY2fib80svqib7bK
	 4Jru68hvLpd4F7LyIwkQoK2EcQD+emCAHiADIFJiEroSwwRcDCGnRRtG42yGcCBKl3
	 Cnz5Fo6beklrJr/qmYwzZic+E6kVv50i4A1KJHPkjg7HhXn0Xuf0JrZBgbBnCJPiim
	 TwbA6Jnm2MQoKdTwQNdmZS3C3pFGDXXrkjxazxnaGQ53AKmcoIEzBRrcpC/guVShSE
	 8bJ4MkC1kT3hIywen3wGvY/QE2qqBUsKyN4YK1nShrPg6nSw56NmjyFqn+sgiEoLWN
	 jxQiwpviSJ3NA==
Message-ID: <sashiko-outbox-292188@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] NFSv4: reject id_resolver keys not requested by
 the idmapper
Reply-To: sashiko-reviews@lists.linux.dev
To: "Titouan Ameline de Cadeville" <titouan.ameline@gmail.com>, "David
 Howells" <dhowells@redhat.com>, "Jarkko Sakkinen" <jarkko@kernel.org>, "Trond
 Myklebust" <trondmy@kernel.org>, "Anna Schumaker" <anna@kernel.org>
Cc: "Steve French" <sfrench@us.ibm.com>, "Jeff Layton" <jlayton@kernel.org>, "Wang
 Lei" <wang840925@gmail.com>, "Bryan Schumaker" <bjschuma@netapp.com>, "Benjamin
 Coddington" <bcodding@hammerspace.com>, "Thorsten Blum" <blum@kernel.org>, "Tim
 Bird" <tim.bird@sony.com>, "Yingjie Wang" <x-professor@outlook.com>, keyrings@vger.kernel.org, "BINAND
 Nicolas" <nibi8z@proton.me>, "Chuck Lever" <cel@kernel.org>
In-Reply-To: <20261229001646.338502-2-titouan.ameline@gmail.com>
References: <20261229000331.333645-1-titouan.ameline@gmail.com>
 <20261229001646.338502-1-titouan.ameline@gmail.com>
 <20261229001646.338502-2-titouan.ameline@gmail.com>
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
Date: Wed, 30 Dec 2026 00:17:18 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] NFSv4: nfs_idmap_init() registers key type before setting
  id_resolver_cache
--

commit e99479ed9e6453bdbef7bb5ef4d824cfd28d0cb4
Author: Titouan Ameline de Cadeville <titouan.ameline@gmail.com>

NFSv4: reject id_resolver keys not requested by the idmapper

This commit adds a vet_description callback to key_type_id_resolver so
that only callers using the id_resolver_cache credentials can create
id_resolver keys.

> diff --git a/fs/nfs/nfs4idmap.c b/fs/nfs/nfs4idmap.c
> index bc397110d977f..2728520d1f5e9 100644
> --- a/fs/nfs/nfs4idmap.c
> +++ b/fs/nfs/nfs4idmap.c
> @@ -183,8 +183,16 @@ static int nfs_map_numeric_to_string(__u32 id, char =
*buf, size_t buflen)
>  	return snprintf(buf, buflen, "%u", id);
>  }
> =20
> +static int id_resolver_vet_description(const char *description)
> +{
> +	if (current_cred() !=3D id_resolver_cache)
> +		return -EPERM;
> +	return 0;
> +}
> +
>  static struct key_type key_type_id_resolver =3D {
>  	.name		=3D "id_resolver",
> +	.vet_description =3D id_resolver_vet_description,

[Severity: Low]
Can this read of id_resolver_cache race with nfs_idmap_init()?

In nfs_idmap_init(), register_key_type(&key_type_id_resolver) publishes
the key type and drops key_types_sem before id_resolver_cache =3D cred
runs.  When nfsv4 is loaded as a module, a concurrent add_key(2) can look
up the key type and enter id_resolver_vet_description() before that store:

CPU0                                CPU1
nfs_idmap_init()
  register_key_type(
    &key_type_id_resolver)
                                    add_key()
                                      key_type_lookup()
                                      ...
                                      id_resolver_vet_description()
  id_resolver_cache =3D cred;             read id_resolver_cache  <-- data =
race

Neither side synchronizes the access to id_resolver_cache, which triggers
a KCSAN data race during module load (though normal builds still fail
closed with -EPERM since id_resolver_cache starts as NULL).

Assigning id_resolver_cache before register_key_type(&key_type_id_resolver)
and clearing it on error after unregistering would order the store before
publication via key_types_sem.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229001646.3385=
02-1-titouan.ameline@gmail.com?part=3D2
