Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798198902;
	b=TajC8yVBzuk0dg0redmsMbPdMpF0uJalObhmbn1XoZIIyWtlDFV4jquBur/SW04uQ/3L
	 wq1YpQEZ3XLDITgJEvhPbs+HrFFjn6IBs/nMMwNs7P2lDx5gayzTs7kQ1RhcC568F1EmR
	 7tfsXmPex1gpF6bT3qmJNsW2VRiVmOom42/2ex4uYjseD4BECH3ggvPwGIlOQkzqwzm5s
	 zJ1NDxcq3u++PbL6LPW7wUTJ+USx6pt6kupsJ5b7BvZc1IHydiyTfPre/O4i7zc5ERGaM
	 sP1KkSxDSqIl0cZflZZ3E0LKs9eNZYCn/s+ddXrq9G8vEeMU01grng4ZqF4YVmlP+lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798198902;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=s9v5ujjHIOJHjmWIehl1uR+lqdLN2CvfidlMj/Qbqk8=;
	b=skuuBFvwzCsOycYflQEaH9KS8BDQtX3nVR5UWTO9az3fgQlnh0suAM+hgyhSQMzFO5jY
	 cSywNMdQ66qA+hfERTzJPwK+mkn8ROLaZtfsTXmr933iagyepdi6K/xDAkuSMfu/ZaKvq
	 Y1RTuHQVQOcUnpYs7VJusQCzwwMQoPwwkFUv9t9pcF5lZOiwtp+UYEWYM2q9VimUSgbqU
	 B09pQNmhzfEE2T0QETLqtNp5/2R3ld2RVyMI6DgIqr+OUdgDpfS/IOdmqcGyZTBLWP2rW
	 xKS8EWQfLWQFgmza90kRBfLTSpA5mKXgUfVDqezzhMDFAHpbKZLuUK63AK8gJahEjnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=chNx8We1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCE0D606A31A
	for <keyrings@vger.kernel.org>; Fri, 25 Dec 2026 11:41:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=chNx8We1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5013C1F000D9;
	Fri, 25 Dec 2026 11:41:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798198902;
	bh=s9v5ujjHIOJHjmWIehl1uR+lqdLN2CvfidlMj/Qbqk8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=chNx8We1q1xwy5ECXHgs+rawfm4X2mL+WwrOtlKYkidMkiPf8OXagyokfkRTmszRK
	 XE3ox7CfOy6yMpyE5lQo0jUdj0YpLKRgNOtzcgxjrCr4JLGRDGydBfjR0HvwPNU5hU
	 7KjDWJq6LxQ+HWk7Fea64SP1xiAwHiuCZEVwojkInW5G/fhJv/FMx4YHhaEbo8EfHk
	 neW+742SPtq3McuRdEPx7jmM9R047vpEklr9ju55+hmHPKqQUQbXZBifpIf3kf+syj
	 jdzXvlyNdyFd301Kvi1Z/wVSbXHVkKrh73Xgru3lF+8UNpfIS4ZGT56NtFA3BmZSHd
	 lfPEneurZMJHQ==
Message-ID: <sashiko-outbox-288197@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] ima: Fix blacklist fail-open for ML-DSA modsigns
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ryan Prinz" <rc4d5a@protonmail.com>, "Mimi Zohar" <zohar@linux.ibm.com>, "Roberto
 Sassu" <roberto.sassu@huawei.com>, "Dmitry Kasatkin" <dmitry.kasatkin@gmail.com>
Cc: "David Howells" <dhowells@redhat.com>, "Eric Snowberg" <eric.snowberg@oracle.com>, keyrings@vger.kernel.org
In-Reply-To: <20261225112638.3254756-2-rc4d5a@protonmail.com>
References: <20261225112638.3254756-1-rc4d5a@protonmail.com>
 <20261225112638.3254756-2-rc4d5a@protonmail.com>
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
Date: Fri, 25 Dec 2026 11:41:41 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] ima: ima_collect_modsig() falls back on all pkcs7_get_digest()
  errors
- [Medium] ima: fallback payload digest alters d-modsig template
  measurements
- [Medium] ima: ML-DSA blacklist fallback misses UEFI dbx SHA-256 on
  non-SHA256 IMA
- [Low] ima: kernel-doc and caller comments contradict
  ima_collect_modsig() return
--

commit 361f3323fabbd07da71334460a3230c4ef91a86f
Author: Ryan Prinz <rc4d5a@protonmail.com>

ima: Fix blacklist fail-open for ML-DSA modsigns

This commit adds a fallback in ima_collect_modsig() to hash the detached
payload with ima_hash_algo when pkcs7_get_digest() returns an error, so
ima_check_blacklist() has a digest to look up.

> diff --git a/security/integrity/ima/ima_modsig.c b/security/integrity/ima=
/ima_modsig.c
> index e640a9a53508e..3db45e2cb6b92 100644
> --- a/security/integrity/ima/ima_modsig.c
> +++ b/security/integrity/ima/ima_modsig.c

[ ... ]

> @@ -118,6 +119,26 @@ bool ima_collect_modsig(struct modsig *modsig, const=
 void *buf, loff_t size)
>  	/* Ask the PKCS7 code to calculate the file hash. */
>  	rc =3D pkcs7_get_digest(modsig->pkcs7_msg, &modsig->digest,
>  			      &modsig->digest_size, &modsig->hash_algo);
> +	if (!rc)
> +		return true;

[Severity: High]
Should this fallback only run when rc =3D=3D -EINVAL, and return false on a=
ll
other pkcs7_get_digest() errors?

Appending a dummy second SignerInfo makes pkcs7_get_digest() return -EBADMS=
G.
Falling back then checks .blacklist with ima_hash_algo instead of the valid
signer's digest algorithm, while pkcs7_verify() and pkcs7_validate_trust()
still succeed on the trusted signer.

Similarly, if pkcs7_digest() fails with -ENOMEM, ima_calc_buffer_hash() can
still succeed using the pre-allocated ima_shash_tfm and a stack descriptor,
checking the wrong algorithm before ima_modsig_verify() retries.

Keeping modsig alive after pkcs7_digest() fails past sig->m allocation (for
example on desc allocation failure or an authenticatedAttrs messageDigest
error) also causes the later ima_modsig_verify() -> pkcs7_digest() call to
hit if (sig->m) return 0 with uninitialized heap memory or skipped
messageDigest validation.

Finally, returning true on real errors lets ima_store_measurement() record a
fallback d-modsig entry for malformed or digest-mismatched PKCS#7 messages.

> +
> +	/*
> +	 * No content digest was exported.  Hash the detached payload with
> +	 * ima_hash_algo so the blacklist check still has a digest to
> +	 * compare; fail closed if hashing itself fails.
> +	 */
> +	struct ima_max_digest_data hash;
> +	struct ima_digest_data *hash_hdr =3D container_of(&hash.hdr,
> +					struct ima_digest_data, hdr);
> +
> +	hash.hdr.algo =3D ima_hash_algo;
> +	hash.hdr.length =3D hash_digest_size[ima_hash_algo];

[Severity: Medium]
Can hardcoding ima_hash_algo here still fail open against UEFI dbx and
MokListXRT revocations?

get_handler_for_dbx() loads UEFI dbx binary revocations into .blacklist
exclusively as 32-byte SHA-256 digests.  With the default
IMA_DEFAULT_HASH_SHA1 (or SHA-512), is_binary_blacklisted() looks up a
non-SHA-256 digest and cannot match those firmware-provisioned entries.

> +	if (ima_calc_buffer_hash(buf, size, hash_hdr))
> +		return false;

[Severity: Low]
Should the kernel-doc on ima_collect_modsig() and the caller comment on
ima_collect_measurement() in security/integrity/ima/ima_api.c be updated?

Both still state that digest export is best-effort and that modsig is
discarded only when detached data cannot be supplied, whereas this path now
returns false when fallback hashing fails.

> +	modsig->hash_algo =3D hash_hdr->algo;
> +	modsig->digest_size =3D hash_hdr->length;
> +	memcpy(modsig->payload_digest, hash_hdr->digest, hash_hdr->length);
> +	modsig->digest =3D modsig->payload_digest;

[Severity: Medium]
Does populating modsig->digest and modsig->hash_algo here also change
d-modsig measurement output without being mentioned in the commit message?

ima_get_modsig_digest() exposes these fields to ima_eventdigest_modsig_init=
()
as well as ima_check_blacklist().  Previously, when pkcs7_get_digest()
failed, ima_eventdigest_modsig_init() returned -EINVAL and
ima_store_measurement() skipped the ima-modsig template entry; now it recor=
ds
the fallback ima_hash_algo digest in d-modsig and extends the PCR.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225112638.3254=
756-1-rc4d5a@protonmail.com?part=3D2
