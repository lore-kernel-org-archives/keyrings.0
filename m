Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679070;
	b=IhsCu/bjWjdJ+pk+KeoVMbzrqmoVdHHsoKIRjKM0jem8l9AgZ5F9SFxIT3s3kX8GmJlB
	 AQb4yPZg4R5Qu0HHwbjop0clLVhdB4gJSm3FbArpTrgUH20579sMpiQ20660CAHFpdSNi
	 7wihN9jKyblhVFazELyEIEiGGpSFpQmTuQ41lIrlz/o8++jkExUtFwTw1KJ3e1XFYeAma
	 pPtk8clCQJEXbFTKvNFqwrY4/EZgeZxAQXpttva99cUD1aDlRfrVdGSUeG5N2590qpgE6
	 xaen5MWqs8ABsJLSL7iVdmuUiQYYRPVmlXYbE+W3GXJTzlWLXA4lb9QrhaM0OazneMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679070;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Mime-Version:Content-Type:
	 Date:Message-Id:From:To:Subject:Cc:References:In-Reply-To:
	 X-Scanned-By;
	bh=pyz/6LtVXKlr9a8y6cJXQ97xxKeBLYNt/uur4yDC4cQ=;
	b=HVDbSbudd/o91Vfb/5NmNfLJhbKDJku7F/2IGi2QozPvAztLuKrM5f+hT65u5NaWJAu2
	 h1+T11aGHxZh0kM7fFZZpNhz6CqtIURSVEwYgJFbH9kUzEd9qCyzfz9kOUuuirOba/AMm
	 Pkp38Si9XGKaail0SK6rH8oS32YMoAW2Ivj+mt0Y1yLtdKR3AL7u10QpZXacLO/DuPkET
	 EReLAkLlJe4nX/jn2n3nCi+htyyg4vgs5zoMurKOCU4DZzFEV1qrHtuH87oOIlD4nfXM1
	 VptgN0TQGeajkPGzB5hg5SoPifP81T8ge31UuIbljv3oWVtNFPLhjp0NSkwc0kknvqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=clPhoBi9;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3082606A32F
	for <keyrings@vger.kernel.org>; Mon,  7 Dec 2026 21:31:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3082606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=clPhoBi9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796679068;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=pyz/6LtVXKlr9a8y6cJXQ97xxKeBLYNt/uur4yDC4cQ=;
	b=clPhoBi9QDssfCG+XuxnXTq7QbSbIgL68Q/XwYM2h8clLE5IpwIYRNlbrz4UhpAkFY5mxb
	QZSMgcLYaj7SjZoksdkJd0RULgb8RuRRsn7kCkSpbas4LkCKBPJe7NF7mp82LJ0oh1KYUj
	6Gi15fD9qqJI284zhFl9jHQjFt5/5MQ=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-556-o-fRxVzaP-K4kzyvzhFwhw-1; Mon,
 7 Dec 2026 21:31:04 +0000
X-MC-Unique: o-fRxVzaP-K4kzyvzhFwhw-1
X-Mimecast-MFC-AGG-ID: o-fRxVzaP-K4kzyvzhFwhw_1796679063
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id A2EF1193F077;
	Mon,  7 Dec 2026 21:31:02 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id E9C59300039A;
	Mon,  7 Dec 2026 21:31:01 +0000 (UTC)
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: multipart/signed;
 boundary=cf0193eff70fdbcde7b5dd2a53db8a2e5fbeca143f5b4d2d703d2e79677a;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Mon, 07 Dec 2026 18:31:00 -0300
Message-Id: <DNETKLTF7K1T.17L08VPJ14O3G@redhat.com>
From: "Bruno Meneguele" <bmeneg@redhat.com>
To: "Mimi Zohar" <zohar@linux.ibm.com>, <linux-integrity@vger.kernel.org>
Subject: Re: [RFC PATCH 5/8] ima: record data-signing algorithms by name in
 'd-modsig'
Cc: <linux-kernel@vger.kernel.org>, <keyrings@vger.kernel.org>,
 <roberto.sassu@huawei.com>, <dhowells@redhat.com>, <bauerman@linux.ibm.com>
References: <20261127025912.1383750-1-bmeneg@redhat.com>
 <20261127025912.1383750-6-bmeneg@redhat.com>
 <5fa765fb2576f4e06195f888c86afe226d103582.camel@linux.ibm.com>
In-Reply-To: <5fa765fb2576f4e06195f888c86afe226d103582.camel@linux.ibm.com>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4

--cf0193eff70fdbcde7b5dd2a53db8a2e5fbeca143f5b4d2d703d2e79677a
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8; format=Flowed

On Mon Dec 7, 2026 at 12:03 PM -03, Mimi Zohar wrote:
> Hi Bruno,
>
> On Thu, 2026-11-26 at 23:59 -0300, Bruno Meneguele wrote:
>> A signer whose algorithm signs the data directly (eg. ML-DSA) has no
>> content digest unless it carries authenticated attributes. With
>> authenticated attributes, which sign-file uses for ML-DSA when built
>> against OpenSSL 3.x, 'd-modsig' holds the messageDigest attribute, while
>> the signature covers the attributes and not that digest.
>
> The signature covers the attributes, and messageDigest is one of them. A
> verifier with d-modsig and modsig can check that the attribute matches d-=
modsig
> and that the signature covers the attributes.  That is the same as sigv3,=
 where
> the signature covers a structure containing the hash, and the hash is in =
the
> template.
>

Read my comment below.

>> Record such a signer by the name of its signature algorithm instead of a
>> hash algorithm, with an empty digest (e.g. "mldsa65:" '\0'), with or
>> without authenticated attributes. A verifier needs to traverse the 'mods=
ig'
>> field to find out authattr's presence. Signers that sign a digest are
>> recorded as before.
>>
>> Signed-off-by: Bruno Meneguele <bmeneg@redhat.com>
>> ---
>>  Documentation/security/IMA-templates.rst  |   4 +-
>>  security/integrity/ima/ima_template_lib.c | 113 ++++++++++++++--------
>>  2 files changed, 75 insertions(+), 42 deletions(-)
>>
>> diff --git a/Documentation/security/IMA-templates.rst b/Documentation/se=
curity/IMA-templates.rst
>> index 15b4add314fc..4ec0440b27f1 100644
>> --- a/Documentation/security/IMA-templates.rst
>> +++ b/Documentation/security/IMA-templates.rst
>> @@ -69,7 +69,9 @@ descriptors by adding their identifier to the format s=
tring
>>     algorithm (field format: <hash algo>:digest);
>>   - 'd-ngv2': same as d-ng, but prefixed with the "ima" or "verity" dige=
st type
>>     (field format: <digest type>:<hash algo>:digest);
>> - - 'd-modsig': the digest of the event without the appended modsig;
>> + - 'd-modsig': the digest of the event without the appended modsig or a=
 signature
>> +   algorithm name followed by an empty digest (<signing algo>: \0) when=
 direct data
>> +   algorithms are used, e.g. ML-DSA;
>>   - 'n-ng': the name of the event, without size limitations;
>>   - 'sig': the file signature, based on either the file's/fsverity's dig=
est[1],
>>     or the EVM portable signature, if 'security.ima' contains a file has=
h.
>> diff --git a/security/integrity/ima/ima_template_lib.c b/security/integr=
ity/ima/ima_template_lib.c
>> index 0609a8f7a127..a2aeaae83065 100644
>> --- a/security/integrity/ima/ima_template_lib.c
>> +++ b/security/integrity/ima/ima_template_lib.c
>> @@ -286,24 +286,27 @@ int ima_parse_buf(void *bufstartp, void *bufendp, =
void **bufcurp,
>>  	return 0;
>>  }
>>
>> +/*
>> + * digest formats:
>> + *  - DATA_FMT_DIGEST: digest
>> + *  - DATA_FMT_DIGEST_WITH_ALGO: <hash algo> + ':' + '\0' + digest,
>> + *  - DATA_FMT_DIGEST_WITH_TYPE_AND_ALGO:
>> + *	<digest type> + ':' + <hash algo> + ':' + '\0' + digest,
>> + *
>> + *    where 'DATA_FMT_DIGEST' is the original digest format ('d')
>> + *      with a hash size limitation of 20 bytes,
>> + *    where <digest type> is either "ima" or "verity",
>> + *    where <hash algo> is the hash_algo_name[] string.
>> + */
>> +#define IMA_MAX_DIGEST_ENTRY_SIZE (DIGEST_TYPE_NAME_LEN_MAX + \
>> +				   CRYPTO_MAX_ALG_NAME + 2 + \
>> +				   IMA_MAX_DIGEST_SIZE)
>> +
>>  static int ima_eventdigest_init_common(const u8 *digest, u32 digestsize=
,
>>  				       u8 digest_type, u8 hash_algo,
>>  				       struct ima_field_data *field_data)
>>  {
>> -	/*
>> -	 * digest formats:
>> -	 *  - DATA_FMT_DIGEST: digest
>> -	 *  - DATA_FMT_DIGEST_WITH_ALGO: <hash algo> + ':' + '\0' + digest,
>> -	 *  - DATA_FMT_DIGEST_WITH_TYPE_AND_ALGO:
>> -	 *	<digest type> + ':' + <hash algo> + ':' + '\0' + digest,
>> -	 *
>> -	 *    where 'DATA_FMT_DIGEST' is the original digest format ('d')
>> -	 *      with a hash size limitation of 20 bytes,
>> -	 *    where <digest type> is either "ima" or "verity",
>> -	 *    where <hash algo> is the hash_algo_name[] string.
>> -	 */
>> -	u8 buffer[DIGEST_TYPE_NAME_LEN_MAX + CRYPTO_MAX_ALG_NAME + 2 +
>> -		IMA_MAX_DIGEST_SIZE] =3D { 0 };
>> +	u8 buffer[IMA_MAX_DIGEST_ENTRY_SIZE] =3D { 0 };
>>  	enum data_formats fmt =3D DATA_FMT_DIGEST;
>>  	u32 offset =3D 0;
>>
>> @@ -451,6 +454,44 @@ int ima_eventdigest_ngv2_init(struct ima_event_data=
 *event_data,
>>  					   field_data);
>>  }
>>
>> +/*
>> + * ima_modsig_digest_entry - encode the content digest of one modsig si=
gner
>> + * @modsig: the appended signature
>> + * @index: zero-based index of the signer
>> + * @entry: output buffer
>> + *
>> + * The entry has the DATA_FMT_DIGEST_WITH_ALGO format. A signer whose a=
lgorithm
>> + * signs the data directly (eg. ML-DSA) is recorded by the name of that
>> + * algorithm instead, with empty digest (eg. "mldsa65:"), regardless of
>> + * authenticated attributes being present or not.
>> + *
>> + * Return: the entry length on success, a negative error code otherwise=
.
>> + */
>> +static int ima_modsig_digest_entry(const struct modsig *modsig,
>> +				   unsigned int index, u8 *entry)
>> +{
>> +	const char *sig_algo;
>> +	enum hash_algo algo;
>> +	const u8 *digest;
>> +	u32 size;
>> +	int len, rc;
>> +
>> +	rc =3D ima_get_modsig_digest(modsig, index, &algo, &digest, &size,
>> +				   &sig_algo);
>> +	if (rc)
>> +		return rc;
>> +
>> +	if (sig_algo)
>> +		return sprintf(entry, "%s:", sig_algo) + 1;
>> +
>> +	if (algo >=3D HASH_ALGO__LAST || !size || size > IMA_MAX_DIGEST_SIZE)
>> +		return -EINVAL;
>
> Please test the digest first, so that a signer with authenticated
> attributes is recorded as <hash algo>:<digest>.  The signature algorithm
> name would be used only when there is no digest.
>

My goal was to keep what verifiers can rely on today: a d-modsig value that=
 can
be matched directly against the modsig's signature block.

With direct data algorithms, the signature covers the whole AuthAttrs block=
, not
messageDigest alone, so a verifier checking the signature has to use that b=
lock
anyway and messageDigest in d-modsig doesn't really help much. Verifiers th=
at
today rely on a "sha512:<digest>" value as the signed content hash would ha=
ve to
start looking at modsig first.

In other words, with this patch as-is, "<hash_algo>:<digest>" always means =
the
signature covers that digest, while "<sig_algo>:" means the verifier needs =
to do
additional work with the modsig field. Recording messageDigest makes
"<hash_algo>:<digest>" mean either one, depending on the signer's algorithm=
 and
the OpenSSL version used with sign-file.

That said, I see the parallel with sigv3 and if you prefer d-modsig to alwa=
ys
hold the content digest when there is one, I'm fine changing it, and I'll a=
dd to
IMA-templates doc that the signature may cover it through the authenticated
attributes.

> Nit: scnprintf() with the buffer size would be safer than sprintf().
>

Good point. I'm going to change it on v2.

> thanks,
>
> Mimi
>
>> +
>> +	len =3D sprintf(entry, "%s:", hash_algo_name[algo]) + 1;
>> +	memcpy(entry + len, digest, size);
>> +	return len + size;
>> +}
>> +
>>  /*
>>   * This function writes the digest of the file which is expected to mat=
ch the
>>   * digest contained in the file's appended signature.





--
Bruno Meneguele
PGP Key: http://bmeneg.com/pubkey.txt


--cf0193eff70fdbcde7b5dd2a53db8a2e5fbeca143f5b4d2d703d2e79677a
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQFGBAABCgAwFiEEdWo6nTbnZdbDmXutYdRkFR+RokMFAmsXJZQSHGJtZW5lZ0By
ZWRoYXQuY29tAAoJEGHUZBUfkaJDg3cH/RSIbNAA273FGEsFdzafZU1bacfCqstk
hD/5dNNsTpE2IgyMVlc5JIdIYrtTuunyYJwppMTjdnocMZanL7tAbasa7faJ6x7F
+lXtSIagzm/aditeZv6dmtVIFql6D+x5fnrECGNjQ+qXjvz4VVTOC16VqoTar2Sj
iitZf+GNnZQt092EWSeMMCQDp02I/ZgsEfPFHJWbDFa/FEZWk/Q2wNNoFANV3hta
8rFSHyIs2wPbT4OOaKWTvDWgKQNkOo26Q2om1tWifNhQQnzC9OxWiO1sj7kGo8dv
l5O3EWr1XiJPuh3r1GXmY6YupMMqYBFzS5LDFc10dMfKafsA3zCm5w0=
=6U/L
-----END PGP SIGNATURE-----

--cf0193eff70fdbcde7b5dd2a53db8a2e5fbeca143f5b4d2d703d2e79677a--

