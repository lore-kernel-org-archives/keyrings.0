Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798649396;
	b=AsTiSv3kUEKNNG2hTO3PYjJXFBFqY5kQeR2FsbjEG6iD9eS1+cMm2hMzWI9ZArl73dbh
	 HgXIhz82xo6J9s+NL7gKM/q5vDiYbawBBleCWOBtuFljNa4HND3ENQNUTfb7MIgqpBH0x
	 xmX0XZI2rpRZFp0SoFfqBDAT2ad5Ihq+xWtjBH5xgZjkpQohDaM1FVA+Fm/dZSeX09oUU
	 UL9E8Fw9jw0BKsGyinuU+7xHcoxptSZTU2nAqz3z6iTyIn8MQwzUCVbNRl0OxMIV1wbaJ
	 ZeInee0RThDcVo5olwQkIheIZXdlEWPHZHiT5cGKU1MwfKTeiefRIJ+8ZYAe5AQZDzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798649396;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gVmM3kyJWPtbzkuxOHF471yAeJtthAzOnwp8oHMgPuY=;
	b=g5wd04SzzB29i9CNjWAw5taGGb9bC9ekG78bQA66cVhCVhOeAdnAT7HSXdzdKhVBvRK0
	 tKwSGz2o9Jxr8B4hLPMXV/5mkNUcz+wssg0DaCI8lIEWaI58vDPnKw94XDJFDX6H1np0E
	 Cu1QrlHMvSd5gAYa5hrnTBx4uSHQoz79mekCpUOwb1J6gAB2tHiS1OE3X1socs54oPvz2
	 JJryFeQEyU6fLVashRfgueF6R+NtyZxcIoc5RyPgqkAYX2L7JJ/whD0lD3agPdL3lW6hJ
	 +dP6w+38ANM56lZtIFFU1z71qryLD37ZzfNk2/YP+YglHkAojq7yIKXLjo32GsLW/Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=opHBFU3y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70F46606A31F;
	Wed, 30 Dec 2026 16:49:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=opHBFU3y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 007911F000CE;
	Wed, 30 Dec 2026 16:49:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798649396;
	bh=gVmM3kyJWPtbzkuxOHF471yAeJtthAzOnwp8oHMgPuY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=opHBFU3ygzIpcc3YG9ezcsDpunIhhVfX/FOkt6RXyoQrxr7BT9x+QSY86ujob0IAd
	 AzoYtM5JVeiDKM7THHiKllJNP8fGl6xODFc0mt8aeukf6NVSbtr8GXSkxZ0eadV4Cl
	 nS07dDKRXL5djoxKR187HVcioRl93LhceNq6Zh41eub5KHv8eLlSEqKCK6fFocmR8m
	 PKF+/EF73vo9jS2aEXJ38A6und4sqDETnRX0TRISSe9ZICkkPSnIFvMArKZxuJFeK5
	 TyQ6JX+/PAcd3blmfDAdyYS/U9nI2ueqrGOOEiBqEZe6RprE3K737ADEqD62eiQiO2
	 zYB/XHFg5sqXg==
Message-ID: <sashiko-outbox-293105@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] KEYS: limit the number of links a nested keyring
 search looks at
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Seong Hyeon" <ihopenre@gmail.com>, dhowells@redhat.com, jarkko@kernel.org
Cc: paul@paul-moore.com, jmorris@namei.org, serge@hallyn.com, keyrings@vger.kernel.org, linux-security-module@vger.kernel.org
In-Reply-To: <20261230163102.1899-2-ihopenre@gmail.com>
References: <20261230163102.1899-1-ihopenre@gmail.com>
 <20261230163102.1899-2-ihopenre@gmail.com>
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
Date: Wed, 30 Dec 2026 16:49:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] keys: search_cred_keyrings_rcu() keeps searching keyrings
  after -ELOOP
--

commit 70ed557cc382003f0275d52146b3c6bea684a84d
Author: Lee Seong Hyeon <ihopenre@gmail.com>

KEYS: limit the number of links a nested keyring search looks at

This commit bounds the total number of keyring links examined during a
nested keyring search to 2^18, failing the search with -ELOOP once the
limit is reached, and shares that limit across the keyrings searched by
search_process_keyrings_rcu().

> diff --git a/security/keys/process_keys.c b/security/keys/process_keys.c
> index c878a5f8d47ca..1e62078aed864 100644
> --- a/security/keys/process_keys.c
> +++ b/security/keys/process_keys.c
> @@ -526,6 +526,10 @@ key_ref_t search_process_keyrings_rcu(struct keyring=
_search_context *ctx)
>  	struct request_key_auth *rka;
>  	key_ref_t key_ref, ret =3D ERR_PTR(-EACCES), err;
> =20
> +	/* all the keyrings searched below share one limit */
> +	ctx->nr_visited =3D 0;
> +	ctx->too_many =3D false;
> +
>  	key_ref =3D search_cred_keyrings_rcu(ctx);
>  	if (!IS_ERR(key_ref))
>  		goto found;
> @@ -557,6 +561,8 @@ key_ref_t search_process_keyrings_rcu(struct keyring_=
search_context *ctx)
>  	/* no key - decide on the error we're going to go for */
>  	if (err =3D=3D ERR_PTR(-ENOKEY) || ret =3D=3D ERR_PTR(-ENOKEY))
>  		key_ref =3D ERR_PTR(-ENOKEY);
> +	else if (ctx->too_many)
> +		key_ref =3D ERR_PTR(-ELOOP);
>  	else if (err =3D=3D ERR_PTR(-EACCES))
>  		key_ref =3D ret;
>  	else

[Severity: Medium]
Should search_cred_keyrings_rcu() and search_process_keyrings_rcu() stop
searching as soon as keyring_search_rcu() returns -ELOOP?

Right now search_cred_keyrings_rcu() saves -ELOOP in err and keeps searching
lower-priority keyrings, and search_process_keyrings_rcu() continues into
rka->cred.

Because search_keyring_tree() runs search_keyring() at depth 0 before
checking KEYRING_SEARCH_MAX_VISITS, a direct key in a lower-priority keyring
can still be returned even though a higher-priority keyring was cut short
before a shadowing key.

Checking -ENOKEY before ctx->too_many here also lets a negative key in
another keyring mask -ELOOP, unlike search_keyring_tree() which overwrites
an earlier negative key with -ELOOP.

Continuing past the limit also lets iterative key types run full
keyring_iterate() walks on remaining top-level keyrings, and leaves
search_cred_keyrings_rcu() returning -EAGAIN over -ELOOP when another
keyring returned -EAGAIN.

Returning ERR_PTR(-ELOOP) immediately from search_cred_keyrings_rcu() and
stopping before rka->cred in search_process_keyrings_rcu() would avoid these
issues and remove the need for ctx->too_many.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230163102.1899=
-1-ihopenre@gmail.com?part=3D1
