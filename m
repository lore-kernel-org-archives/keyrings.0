Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798589146;
	b=FO+4aWToJg8ytDWOtK7u2JRT51LYCvJMDGht9bFPSR+s1N+f4LwOK3bKINf/5I6RtEK1
	 L2W54x1BXf6JUDUAKfVYBiEfCL48CIzhwF1mfHkYaWjuhiM52/nifKlbAk35HeGcV/TsR
	 5fahsPVrXahie0Gbt9pnNscXvC5RhCbbWoD5tCnv8tigLYHgLLWJKwyJD6xs/8CPP8qkW
	 hIAB8ShNEcHKxjEnpLafQNlRXHSrk0TfNgqI7bXnJbgMkcIqg/Qc9m1OMbqVGUsJh165i
	 bO8V7V8MyF5rlhTjuv4CaFw6HDpaJSMTQUEROPZVfsY8far8v8Iw+3eRBnqQMMPyfpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798589146;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/JOI6k1rau4XVDW9h5GqXVWhV2kWct/dh5KFgxp4NQo=;
	b=AsPTUBnixdsO+jVxm4DS0l0CCFgU27YcYwog7JlY3UCLlojnATxjYYzKmDqnECCtKf4q
	 C2DNU0aMQYOKlOsN+esumHTWH2wcRHWp02ErMFQBXyfuym2g7RYPSfeCXjyogFvaHI8vM
	 jnkzQweRUQZNLaZKZXv2IXK/1MuIEAtiPkZYS4gXPcoPNImvqAhtHD/frtK9W8zl441be
	 CwTIb7cL3J2DbFCk/xd/9k50bJVeki5XRb8UGnCrNoXivKp+onFhOR/y4QRLYaqH6jlSE
	 1ulUQcHn62ksBnioa4grsgdKzWKoZIO+iJA2n8mCXUYZiseqK+iwpLvJFhMt0EPAKoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FBB7UWoj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E730D606A68B
	for <keyrings@vger.kernel.org>; Wed, 30 Dec 2026 00:05:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FBB7UWoj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 150C81F000DB;
	Wed, 30 Dec 2026 00:05:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798589145;
	bh=/JOI6k1rau4XVDW9h5GqXVWhV2kWct/dh5KFgxp4NQo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FBB7UWojXd2pI/ktDLmrJT2qbDxiWnI+jcbrpK+ZAPCum0c2DotAUHsm5RxDI+L5m
	 xZRNjJo9CcyNNL8PfmjxVZybPaSXMvoUulpIt/k7suZzgk1Ihh6X+qME6ehAtEtizv
	 epkWphPoqkKtJSM33QbW90GACCilaG5YEQXGvf744OXwPSdWBoNz5qxzKOD+3UYLC2
	 vZ2nSWdPjvq07fXBtMl+2fM5u52qD6k/U7P98+DuWKqSNL+rlMxCknmFAQf0aWrALe
	 l2O+93eyeT5Fv8d4aopSFPpNPVXC2vBhDbmdH5u23iy8voLEwUPHsui0OiVgGoBmt6
	 euA6kvxDSI+Lw==
Message-ID: <sashiko-outbox-292185@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] NFSv4: reject id_resolver keys not requested by the
 idmapper
Reply-To: sashiko-reviews@lists.linux.dev
To: "Titouan Ameline de Cadeville" <titouan.ameline@gmail.com>, "David
 Howells" <dhowells@redhat.com>, "Jarkko Sakkinen" <jarkko@kernel.org>, "Trond
 Myklebust" <trondmy@kernel.org>, "Anna Schumaker" <anna@kernel.org>
Cc: "Steve French" <sfrench@us.ibm.com>, "Jeff Layton" <jlayton@kernel.org>, "Wang
 Lei" <wang840925@gmail.com>, "Bryan Schumaker" <bjschuma@netapp.com>, "Benjamin
 Coddington" <bcodding@hammerspace.com>, "Thorsten Blum" <blum@kernel.org>, "Tim
 Bird" <tim.bird@sony.com>, "Yingjie Wang" <x-professor@outlook.com>, keyrings@vger.kernel.org, "BINAND
 Nicolas" <nibi8z@proton.me>, "Chuck Lever" <cel@kernel.org>
In-Reply-To: <20261229000331.333645-2-titouan.ameline@gmail.com>
References: <20261229000331.333645-1-titouan.ameline@gmail.com>
 <20261229000331.333645-2-titouan.ameline@gmail.com>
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
Date: Wed, 30 Dec 2026 00:05:44 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] NFSv4: missing Signed-off-by trailer in commit message
- [Low] NFSv4: data race on id_resolver_cache during nfs_idmap_init()
--

commit d5c5d75d5925aeae8b1510a931b7ea0e8e02319a
Author: Titouan Ameline de Cadeville <titouan.ameline@gmail.com>

> NFSv4: reject id_resolver keys not requested by the idmapper
>
> id_resolver keys carry ID mapping results for the NFS client, which
> requests them while using the private id_resolver_cache credentials.
> Nothing stops userspace from creating keys of this type itself, and
> request_key(2) then has /sbin/request-key run the idmap handler for a
> string chosen by the caller, for the same reason described in the
> preceding dns_resolver commit: no ->vet_description() hook rejects
> callers other than the NFS client itself.
>
> Add one, following the same pattern.  Unlike dns_resolver, no network
> reachability from an isolated namespace has been demonstrated through
> this specific path; this is included as defense in depth against the
> same unauthenticated-upcall shape, not as an independently confirmed
> namespace escape.
>
> The id_legacy type is left alone: it has its own ->request_key() and
> never runs /sbin/request-key.
>
> This is visible to userspace: request_key(2) and add_key(2) can no longer
> create id_resolver keys, even with CAP_SYS_ADMIN, and fail with EPERM.
>
> Fixes: 955a857e0626 ("NFS: new idmapper")
> Reported-by: BINAND Nicolas <nibi8z@proton.me>

[Severity: High]
The commit message is missing a Signed-off-by: tag from the author.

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

[Severity: Low]
Can reading id_resolver_cache here race with nfs_idmap_init()?

When nfsv4 is loaded as a module, nfs_idmap_init() publishes
key_type_id_resolver via register_key_type() and drops key_types_sem
before storing id_resolver_cache =3D cred.  A concurrent add_key(2) can
then reach id_resolver_vet_description() during that store:

CPU0                                 CPU1
nfs_idmap_init()
  register_key_type(&key_type_id_resolver)
    up_write(&key_types_sem)
                                     add_key("id_resolver", ...)
                                       ...
                                       key_alloc()
                                         id_resolver_vet_description()
                                           read id_resolver_cache
  id_resolver_cache =3D cred;  <-- data race

Neither access uses READ_ONCE()/WRITE_ONCE() and no lock is shared,
causing a KCSAN data race (though observing NULL still fails closed
with -EPERM).  Setting id_resolver_cache before register_key_type()
and clearing it on error would close the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229000331.3336=
45-1-titouan.ameline@gmail.com?part=3D2
