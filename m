Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798123042;
	b=F+SUlOhar/uyjz3qAN2i/GrGDx9OPpvlWWhoONHJHesd8kHrYwt6yNGvolh1LO9pGsFj
	 wuQqP0TNSWy/l81Y5Vfipvg3RXcM+Ox9LluOkcozOpZNLE/iwF32yoaZoPbB9Rqr8oJ7a
	 x+JrgshChVCP8ZQp2IebuneTWvYwqubbCKQbYbSyOREf+GXq29Gh9OCwH7sEy2EXx5vOd
	 2kSW4XCO3vMEDrFJhUh3QGZ4d++QTpsa9kIVz84j9H8+vN+BN52eAKxuLn1m1TXUuTSZs
	 5946rhPq+PmQLuEmGK3QFJvS8R57AAHZaUt2WuKEx2Nd2oR1XCqvepkYFEc0TP7pClA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798123042;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9eyUTy8LeHdBpelQQrgs6S/MeqytcqzJwCuFOPE/PWE=;
	b=NxuAZjC4MsKC4kM7wbPUC64xFLEHK68WD+ZNOLDS8mbCALDeoCmsP7Po2VW4MymXh5Pz
	 I3BygyTMnoHzH1Dj6aOSd/Cptb0wbl68FlN08kZ+/2aMpfjSTGLgZ+gVbRPWrSk0klCNv
	 xEOY2pp1exfxnhhcnIw0oJjGBuZHHM7JNxW0G2XtHZkoOsAwcGzNg3Ecql+EtWkRbOh4H
	 O6tHKqlOShj87dO3lgsHjwU11FTur0D4uZ72TWO4MaorJbRUDNxSownUGA6KKyqEJkKuS
	 /hxGG0lO/CZ6klimjyk56KA5f/Aemv1pW5EDLCFvVG9OUvy4H8939QKyTmEml06pGyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uz6c5fwT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10504606A31A
	for <keyrings@vger.kernel.org>; Thu, 24 Dec 2026 14:37:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uz6c5fwT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A8C61F000D9;
	Thu, 24 Dec 2026 14:37:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798123041;
	bh=9eyUTy8LeHdBpelQQrgs6S/MeqytcqzJwCuFOPE/PWE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Uz6c5fwTiXbb3qEV3iknI39QK7FFlpVSu9eGV5h9xcorqBZfM7EtLf1vdyBDzStoR
	 eKbtTnV8d1GGsAByKTUrbRQaqrgYMTiT/e7iaTwzJMShBa+tFEbXJNbmMoSxuFb2gw
	 b51dfWXEu49pp2yUhL5fYTea+ZocdgM87OZXJ+BjfjPSiLJViv7KJ1I9P4TEsFvNrf
	 YvJngJ2td6gf5iS3h02C5vuCiY1qqL6lem/Vsfy7DUJ/WQB5TTZnn9W1Pa7dLjOiiR
	 QgPvSD313tyHAFyUrYZC6dg0qhWS61NOXzxVm/syiZmSIsyFlvPvn9nJunSKgcQaMQ
	 zwW0wbLusaFsQ==
Message-ID: <sashiko-outbox-287433@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] ima: Fix blacklist fail-open for ML-DSA modsigns
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ryan Prinz" <rc4d5a@protonmail.com>, "Mimi Zohar" <zohar@linux.ibm.com>, "Roberto
 Sassu" <roberto.sassu@huawei.com>, "Dmitry Kasatkin" <dmitry.kasatkin@gmail.com>
Cc: "David Howells" <dhowells@redhat.com>, "Eric Snowberg" <eric.snowberg@oracle.com>, keyrings@vger.kernel.org
In-Reply-To: <20261224142355.3088919-3-rc4d5a@protonmail.com>
References: <20261224142355.3088919-1-rc4d5a@protonmail.com>
 <20261224142355.3088919-3-rc4d5a@protonmail.com>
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
Date: Thu, 24 Dec 2026 14:37:20 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] ima: ima_check_blacklist() fallback hashes full signed file
  instead of payload
- [Medium] ima: ima_check_blacklist() fallback reuses compressed or
  verity iint->ima_hash
- [Low] ima: dead assignment to unused hash_algo in
  ima_check_blacklist()
--

commit 4ae48b01953ef7c8d446af9a8e1a35833821c79c
Author: Ryan Prinz <rc4d5a@protonmail.com>

ima: Fix blacklist fail-open for ML-DSA modsigns

This commit makes ima_check_blacklist() fall back to iint->ima_hash when
ima_get_modsig_digest() returns no digest, so ML-DSA modsigns without
signedAttrs are still checked against the binary blacklist.

> diff --git a/security/integrity/ima/ima_appraise.c b/security/integrity/i=
ma/ima_appraise.c
> index b280488e15fcb..856848d61e0be 100644
> --- a/security/integrity/ima/ima_appraise.c
> +++ b/security/integrity/ima/ima_appraise.c
> @@ -439,6 +439,17 @@ int ima_check_blacklist(struct ima_iint_cache *iint,
>  	if (iint->flags & IMA_MODSIG_ALLOWED && modsig) {
>  		ima_get_modsig_digest(modsig, &hash_algo, &digest, &digestsize);
> =20
> +		/*
> +		 * ML-DSA modsigns carry no intermediate digest for IMA to
> +		 * use when signedAttrs are absent, so fall back to the file
> +		 * digest IMA collected itself in that case.
> +		 */
> +		if (!digest && iint->ima_hash) {
> +			hash_algo =3D iint->ima_hash->hdr.algo;

[Severity: Low]
Is hash_algo ever read in ima_check_blacklist()?  It is only used as an
out-parameter to ima_get_modsig_digest(), so this assignment is dead code.

> +			digest =3D iint->ima_hash->digest;
> +			digestsize =3D iint->ima_hash->hdr.length;
> +		}
> +
>  		rc =3D is_binary_blacklisted(digest, digestsize);

[Severity: High]
Does falling back to iint->ima_hash check the signed file digest instead of
the unsigned payload digest?

ima_collect_modsig() strips the appended PKCS#7 signature and trailer before
computing the modsig digest, which is what .blacklist entries store.
ima_collect_measurement() hashes the full file including the signature into
iint->ima_hash, so payload-hash blacklist entries still never match.

Even if the full signed file were blacklisted, modifying unauthenticated
PKCS#7 fields (such as certificates or CRLs) changes iint->ima_hash without
breaking modsig_verify().  iint->ima_hash also uses the IMA-selected hash
algorithm, which can be steered via a security.ima xattr.

Because ima_collect_modsig() ignores pkcs7_get_digest() errors, multi-signer
PKCS#7 modsigns (which return -EBADMSG) also leave modsig->digest NULL and
hit this fallback.

[Severity: Medium]
Can this fallback pass a compressed archive digest to is_binary_blacklisted=
()
when loading a compressed kernel module?

For MODULE_INIT_COMPRESSED_FILE, init_module_from_file() invokes IMA on
READING_MODULE_COMPRESSED first, hashing the compressed file into
iint->ima_hash and setting IMA_COLLECTED.  The later READING_MODULE call se=
es
IMA_COLLECTED and skips rehashing, leaving the compressed digest in place.

The same mismatch happens if the inode was previously collected under a
digest_type=3Dverity rule, leaving an fs-verity digest in iint->ima_hash.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224142355.3088=
919-1-rc4d5a@protonmail.com?part=3D2
