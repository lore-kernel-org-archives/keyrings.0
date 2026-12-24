Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798129459;
	b=uBW8mvjyoG8A/Rzgm+3d5Z36bOl+FSTKPqdEJj9yPn2l7vTpcCK5BJ09rP4ZbPh8NoPU
	 ZTkCz0kDB8Up3iVUeVxfLQX2URgNwSGtqg6rNuc/isiwB+2Ixw0oEz4aiqOwMe8qPub36
	 c6Lx3MvAHcwFECShklAm1wlCUOzrks0hRcaLJBrj7+CrMRa4FShfFJB467gMwTo85tJqU
	 ss+Ld+iwvvXxuCqwB84NrIJoHfsqvzE6Tpxe3TlH5DMoC3VJw7DZ+m3oHG3abG4SlUbbI
	 5rZLSO+MnzCSm7TO7Ksq1uRK00O0PGsxjAVpXLYlmGKIWTW6JEYBSMTrBQvn934mg+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798129459;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cSlssSBXFILGexPVLLqLGkD1oS9oK10gLus90LPV7pE=;
	b=dR2GkrU/3ZvvBclQ+1cnTzUh5isFyVNDaIZSEPkAxfxFH6as1oMC2mt/+98nLpZv2hIA
	 UJ+f2KTPLNT9PyXPAoG/Z2BbIZF+0zMJIboU4c16jOJNt7qSrfLTnDBv31GVY3r9HePZF
	 ZL7RjtXUDYWVXDQI47kQ8ThC/zzBq1fI6D+GthUPdpRLPF/PTtBXMuYur+MDZyEuGYwsQ
	 DWT3tyShrWqVGQwg8lsfR7Hca4ro/GD298a+/riLTQNmZpm2wUuNuCfp0ft8Jw8gW8ZaX
	 5fMkFVxdTB6+WaRY+qyw45GB8VAk+dhBN8/I7VLW4Y5GKJPT1BUfMnGXMmqDyFom19g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ScnNBSbU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CF9F606A31A
	for <keyrings@vger.kernel.org>; Thu, 24 Dec 2026 16:24:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ScnNBSbU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11EC41F000D9;
	Thu, 24 Dec 2026 16:24:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798129459;
	bh=cSlssSBXFILGexPVLLqLGkD1oS9oK10gLus90LPV7pE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ScnNBSbUis80lYxzHcu40AEp3qbqw5oYsieOstoefXi5LASmFaqe7DkSrc2fFylJY
	 2EJCdnkO6oRwvAVhK8MOIKDLv8T90pf8dcp+nh+gI2/b0nNgsJCkU0uUyj+tzwIiUn
	 vzS0lAW4if9orJ0YNu9xTBE+1ycH8mrD4ruDaRajmgc5Iks32eT9cMU2XMGXRqjT9t
	 ZSxAzBL5xt8YleJjoJjTGoB1fvO0aRwNRdDaxyy2C0kcS+aDgx6BO6O70Pdf4JYOBG
	 K87v5RroxpoAxCXJc3vYkCMZtu9ENfniYbdk0NN8OeSku1GOTu7ec5WWzlWgoY/ufn
	 72nPGQn68todg==
Message-ID: <sashiko-outbox-287503@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] ima: Fix blacklist fail-open for ML-DSA modsigns
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ryan Prinz" <rc4d5a@protonmail.com>, "Mimi Zohar" <zohar@linux.ibm.com>, "Roberto
 Sassu" <roberto.sassu@huawei.com>, "Dmitry Kasatkin" <dmitry.kasatkin@gmail.com>
Cc: "David Howells" <dhowells@redhat.com>, "Eric Snowberg" <eric.snowberg@oracle.com>, keyrings@vger.kernel.org
In-Reply-To: <20261224161103.3154473-2-rc4d5a@protonmail.com>
References: <20261224161103.3154473-1-rc4d5a@protonmail.com>
 <20261224161103.3154473-2-rc4d5a@protonmail.com>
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
Date: Thu, 24 Dec 2026 16:24:18 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] ima: ima_collect_modsig() hashes only with ima_hash_algo,
  failing open
- [Medium] ima: ima_collect_modsig() returns true on hash error, failing
  open
- [Medium] ima: ima_collect_modsig() fallback on all errors alters
  d-modsig output
- [Low] ima: ima_collect_modsig() hashes payload even when digest is
  unused
--

commit 1c7f1321585d8076ffa630e35107dba9359d88e6
Author: Ryan Prinz <rc4d5a@protonmail.com>

ima: Fix blacklist fail-open for ML-DSA modsigns

This commit adds a fallback in ima_collect_modsig() to hash the detached
payload with ima_hash_algo when pkcs7_get_digest() returns an error, so
ima_check_blacklist() receives a digest instead of NULL.

> diff --git a/security/integrity/ima/ima_modsig.c b/security/integrity/ima=
/ima_modsig.c
> index e640a9a53508e..fdc240986ff60 100644
> --- a/security/integrity/ima/ima_modsig.c
> +++ b/security/integrity/ima/ima_modsig.c

[ ... ]

> @@ -118,6 +119,26 @@ bool ima_collect_modsig(struct modsig *modsig, const=
 void *buf, loff_t size)
>  	/* Ask the PKCS7 code to calculate the file hash. */
>  	rc =3D pkcs7_get_digest(modsig->pkcs7_msg, &modsig->digest,
>  			      &modsig->digest_size, &modsig->hash_algo);
> +	if (rc) {
> +		/*
> +		 * No content digest exists for ML-DSA without
> +		 * authenticatedAttrs or for multi-signer messages; hash
> +		 * the detached payload instead.
> +		 */

[Severity: Medium]
Should this fallback trigger on every non-zero return from
pkcs7_get_digest()?

pkcs7_get_digest() also propagates -ENOPKG (unsupported signer hash),
-ENOMEM, and -EKEYREJECTED (mismatched authenticatedAttrs) from
pkcs7_digest().  Writing a synthesized ima_hash_algo digest into
modsig->digest and modsig->hash_algo on all errors changes d-modsig
measurement output in ima_eventdigest_modsig_init(), which previously
returned -EINVAL when no signature digest was available.

This also contradicts the inline comment here and the kernel-doc note
that digest export is best-effort.

> +		struct ima_max_digest_data hash;
> +		struct ima_digest_data *hash_hdr =3D container_of(&hash.hdr,
> +						struct ima_digest_data, hdr);
> +
> +		hash.hdr.algo =3D ima_hash_algo;
> +		hash.hdr.length =3D hash_digest_size[ima_hash_algo];

[Severity: High]
Does hashing only with ima_hash_algo still leave blacklist checks failing
open whenever ima_hash_algo differs from the blacklist entry algorithm?

ima_hash_algo defaults to SHA-1 (CONFIG_IMA_DEFAULT_HASH_SHA1) and can be
configured to SHA-512 or SM3.  UEFI dbx and MokListXRT populate
blacklist_keyring with SHA-256 hashes via get_handler_for_dbx(), and
CONFIG_SYSTEM_BLACKLIST_HASH_LIST can hold SHA-256 or SHA-512 entries.

Because is_hash_blacklisted() matches exact raw hex bytes, any mismatch
returns 0 and allows a revoked ML-DSA modsig without authenticatedAttrs
to load.  It also leaves multi-signer bypasses open when a blacklisted
module is wrapped with a dummy SignerInfo to force -EBADMSG.

> +		if (ima_calc_buffer_hash(buf, size, hash_hdr))
> +			return true;

[Severity: Medium]
Should this return false when ima_calc_buffer_hash() fails?

ima_collect_measurement() only frees and clears *modsig when
ima_collect_modsig() returns false.  Returning true leaves modsig->digest
NULL and modsig->digest_size zero, so ima_check_blacklist() calls
is_binary_blacklisted(NULL, 0) and fails open.

Appraisal can still accept the PKCS#7 signature via modsig_verify(), and
ima_eventdigest_modsig_init() returns -EINVAL and drops the measurement.

> +		modsig->hash_algo =3D hash_hdr->algo;
> +		modsig->digest_size =3D hash_hdr->length;
> +		memcpy(modsig->payload_digest, hash_hdr->digest,
> +		       hash_hdr->length);
> +		modsig->digest =3D modsig->payload_digest;
> +	}

[Severity: Low]
Can this skip hashing the detached payload when neither
IMA_CHECK_BLACKLIST nor a d-modsig template is active?

Unlike sig->m for RSA/ECDSA, modsig->payload_digest is never reused by
ima_modsig_verify().  Under policies without check_blacklist or d-modsig
(such as secure_rules[] in arch/powerpc/kernel/ima_arch.c), this adds an
extra full-buffer hash under iint->mutex that ima_free_modsig() discards.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224161103.3154=
473-1-rc4d5a@protonmail.com?part=3D2
