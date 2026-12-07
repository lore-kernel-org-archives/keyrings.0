Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655852;
	b=l+5qrgSLGd8rukbSk+u/pJ85usR1IDrcAms5HqRbwMputt+5s82a4lFwcH9mQBb5I0kN
	 CrtAJrEgIAW8SG+y48Qo3twJUJwjeg6h+JOvkMDbNH4qSaTWnTJYZysm8WhixQfg71jut
	 65AqkJ6RzT7+P7hXzXQlKiOigBs06OD8ggJNc/TdJFDS8sQsU6RDCHjyDqOmOK2IN1oLS
	 UisxoxgcbCLRWnwW3Tj0VRRzy3GgY8mF1z+ew8tTqgOT0zmSkrH1CY5HUMpWe7KMl8jGq
	 zqTc7UUHP3FUxcExb+nIgrRctbDez0R9hpqFUL+uFgaIVCylI28NzzmcEE5J7iJlYSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655852;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ozj68TUmpC4UruHXyNK/jkINzcxUUjmEhsT/iEETBD8=;
	b=eDPs6aU2BGNvuHf9P08drM4dIFxgizszgEH3zXH0qbBPaa8t0XrL9CzkAUlY/R22Ekth
	 Sjlcr8osJXpYKlzUgwM1sA1Gi+0TuvnBpGnX1c6ky8E0YKso4rBFcFGXqj8HocTHLrz9r
	 BRHcvAiyPnHt/8OSmVYmSaqwuc6oRqlNsvF4OvoSldAo6MQ0ToDp/daRngnClI4HwgFyP
	 VcG+VVZfbVhmMWdf9Pnr84u8b2hyc9lKT2o2PosY4xLftixUxBloGm8kmJdTgJ4eGZyIN
	 mRt10zV1U2mFWk0ejcp8QT/mbYE20gaNgHyX/iR6ofoU7xs4OCnMrWsGRau7IxvqjFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=UeUbVs0W;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 455C6606A6A5;
	Mon,  7 Dec 2026 15:04:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 455C6606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=UeUbVs0W
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AUKVU632854;
	Mon, 7 Dec 2026 15:03:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=ozj68T
	UmpC4UruHXyNK/jkINzcxUUjmEhsT/iEETBD8=; b=UeUbVs0WDaHlNiYuraop3E
	svmBxMYiv1zJJL+zUNQVHLdl3YPijT1+855/iNRcT/m5GZFbXEvF69Ecju7wTVxQ
	8icgOri9dLAYiD2dDYLW5QsdlEY9l4P2C8Qqt5f+dyKbfCJLUGs2Mheq2ivOb11Q
	UYL3gQHWZg1AbWvJFuxxc8NOIS+Ul5qlkSIg+GOWyp1D8py4x07aCquvw4A4G9eb
	E+ipgm/O8P0+j2gXXjaknPLUFL7dlzjjwMeeGhc7V+6Wme6wYCVZECQ0//ctXjQB
	mGD262gEkEfy8k+sM5+6HkRpVycCA+DaC5/+i1yQUMvoxOyhMViKjmPz+e+OHH2A
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcuy7ekr4-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 15:03:52 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7EBwbU3798825;
	Mon, 7 Dec 2026 15:03:52 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcwxk5rm9-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 15:03:52 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (smtpav04.wdc07v.mail.ibm.com [10.39.53.231])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7F3qua32637610
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 15:03:52 GMT
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0F85658054;
	Mon,  7 Dec 2026 15:03:52 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 3815A58045;
	Mon,  7 Dec 2026 15:03:51 +0000 (GMT)
Received: from li-43857255-d5e6-4659-90f1-fc5cee4750ad.ibm.com (unknown [9.61.161.253])
	by smtpav04.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 15:03:51 +0000 (GMT)
Message-ID: <5fa765fb2576f4e06195f888c86afe226d103582.camel@linux.ibm.com>
Subject: Re: [RFC PATCH 5/8] ima: record data-signing algorithms by name in
 'd-modsig'
From: Mimi Zohar <zohar@linux.ibm.com>
To: Bruno Meneguele <bmeneg@redhat.com>, linux-integrity@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, keyrings@vger.kernel.org,
        roberto.sassu@huawei.com, dhowells@redhat.com, bauerman@linux.ibm.com
In-Reply-To: <20261127025912.1383750-6-bmeneg@redhat.com>
References: <20261127025912.1383750-1-bmeneg@redhat.com>
	 <20261127025912.1383750-6-bmeneg@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 10:03:50 -0500
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Evolution 3.62.1 (3.62.1-1.fc45) 
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0OSBTYWx0ZWRfXx2pysTllJqbc
 YRDgZMJmOUIIu1GB2A4nr1WzdUfi8SWCK73E3nLuCUJBksU8TBK20yh8f/EtexIZx01PBfloTuW
 pBaa6nN28m3K963ViGBgsOMfvZZj0jugW2JVybqkAZ+N2jAK1q7c8+H8oLFR2f5iUikUJclGcMk
 gyjzRhs3i80qpeRV7NKDUmagkfCzIsOO4/+GuTsSbj/63rYwXnqs5u56wTWiXMi5/KRngmirQt5
 MjNrM2GqrARfAvnzydaSsXFol1nluQlBxMqXNsSgZBJ/3jcyAhyyqX8X4UGnRprsCNCI0XZTBgZ
 f6rwbO5yS59il/8nSLTWB7dUvRTp44Y3djTySE0VcH/J2oeK5IKZljkTwHdC/MQpMLKXs1fIb2K
 OSFllC/vqeaADYmA0/T12Om10VACHH0xg4zOPvam0s+2rMRE5OLJvWbgWj+h8WGcVxBkhXu+lTW
 Y2Ts9qaYjHSkIvFqUjA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0OSBTYWx0ZWRfX8fCYi00q0wet
 jXJO3Qiacm5UuVXE916D/go8MTwEWogjSRmOAorV1LvswHbnUQ+twH60UB8RxQ8Kc26YzuEMS4x
 Cym9eSx6MyMnrbZnmaD5YTWDLngOSK4=
X-Proofpoint-GUID: ffjQlUI2MmY5lDLShk1qDZmhBcVtcNrN
X-Proofpoint-ORIG-GUID: ffjQlUI2MmY5lDLShk1qDZmhBcVtcNrN
X-Authority-Analysis: v=2.4 cv=ELSTQFZC c=1 sm=1 tr=0 ts=6b16cad9 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=20KFwNOVAAAA:8
 a=A1xiSHVHB7TcZt2QtBkA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070049

Hi Bruno,

On Thu, 2026-11-26 at 23:59 -0300, Bruno Meneguele wrote:
> A signer whose algorithm signs the data directly (eg. ML-DSA) has no
> content digest unless it carries authenticated attributes. With
> authenticated attributes, which sign-file uses for ML-DSA when built
> against OpenSSL 3.x, 'd-modsig' holds the messageDigest attribute, while
> the signature covers the attributes and not that digest.

The signature covers the attributes, and messageDigest is one of them. A
verifier with d-modsig and modsig can check that the attribute matches d-mo=
dsig
and that the signature covers the attributes.  That is the same as sigv3, w=
here
the signature covers a structure containing the hash, and the hash is in th=
e
template.

> Record such a signer by the name of its signature algorithm instead of a
> hash algorithm, with an empty digest (e.g. "mldsa65:" '\0'), with or
> without authenticated attributes. A verifier needs to traverse the 'modsi=
g'
> field to find out authattr's presence. Signers that sign a digest are
> recorded as before.
>=20
> Signed-off-by: Bruno Meneguele <bmeneg@redhat.com>
> ---
>  Documentation/security/IMA-templates.rst  |   4 +-
>  security/integrity/ima/ima_template_lib.c | 113 ++++++++++++++--------
>  2 files changed, 75 insertions(+), 42 deletions(-)
>=20
> diff --git a/Documentation/security/IMA-templates.rst b/Documentation/sec=
urity/IMA-templates.rst
> index 15b4add314fc..4ec0440b27f1 100644
> --- a/Documentation/security/IMA-templates.rst
> +++ b/Documentation/security/IMA-templates.rst
> @@ -69,7 +69,9 @@ descriptors by adding their identifier to the format st=
ring
>     algorithm (field format: <hash algo>:digest);
>   - 'd-ngv2': same as d-ng, but prefixed with the "ima" or "verity" diges=
t type
>     (field format: <digest type>:<hash algo>:digest);
> - - 'd-modsig': the digest of the event without the appended modsig;
> + - 'd-modsig': the digest of the event without the appended modsig or a =
signature
> +   algorithm name followed by an empty digest (<signing algo>: \0) when =
direct data
> +   algorithms are used, e.g. ML-DSA;
>   - 'n-ng': the name of the event, without size limitations;
>   - 'sig': the file signature, based on either the file's/fsverity's dige=
st[1],
>     or the EVM portable signature, if 'security.ima' contains a file hash=
.
> diff --git a/security/integrity/ima/ima_template_lib.c b/security/integri=
ty/ima/ima_template_lib.c
> index 0609a8f7a127..a2aeaae83065 100644
> --- a/security/integrity/ima/ima_template_lib.c
> +++ b/security/integrity/ima/ima_template_lib.c
> @@ -286,24 +286,27 @@ int ima_parse_buf(void *bufstartp, void *bufendp, v=
oid **bufcurp,
>  =09return 0;
>  }
> =20
> +/*
> + * digest formats:
> + *  - DATA_FMT_DIGEST: digest
> + *  - DATA_FMT_DIGEST_WITH_ALGO: <hash algo> + ':' + '\0' + digest,
> + *  - DATA_FMT_DIGEST_WITH_TYPE_AND_ALGO:
> + *=09<digest type> + ':' + <hash algo> + ':' + '\0' + digest,
> + *
> + *    where 'DATA_FMT_DIGEST' is the original digest format ('d')
> + *      with a hash size limitation of 20 bytes,
> + *    where <digest type> is either "ima" or "verity",
> + *    where <hash algo> is the hash_algo_name[] string.
> + */
> +#define IMA_MAX_DIGEST_ENTRY_SIZE (DIGEST_TYPE_NAME_LEN_MAX + \
> +=09=09=09=09   CRYPTO_MAX_ALG_NAME + 2 + \
> +=09=09=09=09   IMA_MAX_DIGEST_SIZE)
> +
>  static int ima_eventdigest_init_common(const u8 *digest, u32 digestsize,
>  =09=09=09=09       u8 digest_type, u8 hash_algo,
>  =09=09=09=09       struct ima_field_data *field_data)
>  {
> -=09/*
> -=09 * digest formats:
> -=09 *  - DATA_FMT_DIGEST: digest
> -=09 *  - DATA_FMT_DIGEST_WITH_ALGO: <hash algo> + ':' + '\0' + digest,
> -=09 *  - DATA_FMT_DIGEST_WITH_TYPE_AND_ALGO:
> -=09 *=09<digest type> + ':' + <hash algo> + ':' + '\0' + digest,
> -=09 *
> -=09 *    where 'DATA_FMT_DIGEST' is the original digest format ('d')
> -=09 *      with a hash size limitation of 20 bytes,
> -=09 *    where <digest type> is either "ima" or "verity",
> -=09 *    where <hash algo> is the hash_algo_name[] string.
> -=09 */
> -=09u8 buffer[DIGEST_TYPE_NAME_LEN_MAX + CRYPTO_MAX_ALG_NAME + 2 +
> -=09=09IMA_MAX_DIGEST_SIZE] =3D { 0 };
> +=09u8 buffer[IMA_MAX_DIGEST_ENTRY_SIZE] =3D { 0 };
>  =09enum data_formats fmt =3D DATA_FMT_DIGEST;
>  =09u32 offset =3D 0;
> =20
> @@ -451,6 +454,44 @@ int ima_eventdigest_ngv2_init(struct ima_event_data =
*event_data,
>  =09=09=09=09=09   field_data);
>  }
> =20
> +/*
> + * ima_modsig_digest_entry - encode the content digest of one modsig sig=
ner
> + * @modsig: the appended signature
> + * @index: zero-based index of the signer
> + * @entry: output buffer
> + *
> + * The entry has the DATA_FMT_DIGEST_WITH_ALGO format. A signer whose al=
gorithm
> + * signs the data directly (eg. ML-DSA) is recorded by the name of that
> + * algorithm instead, with empty digest (eg. "mldsa65:"), regardless of
> + * authenticated attributes being present or not.
> + *
> + * Return: the entry length on success, a negative error code otherwise.
> + */
> +static int ima_modsig_digest_entry(const struct modsig *modsig,
> +=09=09=09=09   unsigned int index, u8 *entry)
> +{
> +=09const char *sig_algo;
> +=09enum hash_algo algo;
> +=09const u8 *digest;
> +=09u32 size;
> +=09int len, rc;
> +
> +=09rc =3D ima_get_modsig_digest(modsig, index, &algo, &digest, &size,
> +=09=09=09=09   &sig_algo);
> +=09if (rc)
> +=09=09return rc;
> +
> +=09if (sig_algo)
> +=09=09return sprintf(entry, "%s:", sig_algo) + 1;
> +
> +=09if (algo >=3D HASH_ALGO__LAST || !size || size > IMA_MAX_DIGEST_SIZE)
> +=09=09return -EINVAL;

Please test the digest first, so that a signer with authenticated
attributes is recorded as <hash algo>:<digest>.  The signature algorithm
name would be used only when there is no digest.

Nit: scnprintf() with the buffer size would be safer than sprintf().

thanks,

Mimi

> +
> +=09len =3D sprintf(entry, "%s:", hash_algo_name[algo]) + 1;
> +=09memcpy(entry + len, digest, size);
> +=09return len + size;
> +}
> +
>  /*
>   * This function writes the digest of the file which is expected to matc=
h the
>   * digest contained in the file's appended signature.
