Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655724;
	b=ZSjYG5nmwLvL8qHtArqXBpOX25dodQ+WAwasKlJgmqrEhezRu5CUZstn4QBXB6ajCDjp
	 t0IWWIxeYG+jCo9dUG7afTTpOxg3qCrWwyXOly0QnyBV+BXT/+WxVh5dAd9464IiaYa8I
	 6dyfhB1XuDbpEpfgoE9m23457C1W8a4CJacXch8n+0ynVf4O7jKKOJxhdt+0iIRajtTZr
	 pF46jz6N9HAoH0n8laK+ILh27aXw/8tNAT899h+ccdht6ycXZSSoRDuYI9jMTPGZn5vYv
	 g1TUZphMP+goqaJhFjNSr17PIOGyejsIpqeqkKM2rngN+hFg2UgBGKuVTIuKVTn0fmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655724;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=B7WPHAI7tzMU0eSvYodrQD4GsyMgM1dnySwLa0HZMrg=;
	b=rFTLt2xzN1Na/WpCNnFNowiVps7KNHbyy+EEUEFUVuxuxUZSntDzqPVlgvrxMRMiUWm6
	 UVpfvgNgBXfKcEXNtccDkZb5u8KlNUwzhj4Zp9QESDZJYSVGs7RL8wouaGuaaivV7zoNV
	 e/CrOJKxaCsdemBJ7t+BTQQWSFrGQozBssgqCKORoOKWj4bXvkv4y9PBTCTYm0S5YnTUF
	 TE83qj0dTZ2OWDw9GRJ7hiLZLIyuKLUxnnuPNV4AY1YKDhoreALN84qMLihwqaTAx3S/u
	 N7VcexAOHV6yhDnJmejZhW0CltZMjA5EF8N0yK5KfaPUNqWnR6cv9F+hGosMEgsZtTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b="a93QULl/";
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E22D606A6BD;
	Mon,  7 Dec 2026 15:01:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E22D606A6BD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=a93QULl/
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AUK9a1924412;
	Mon, 7 Dec 2026 15:01:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=B7WPHA
	I7tzMU0eSvYodrQD4GsyMgM1dnySwLa0HZMrg=; b=a93QULl/qgdS+TFuBZHy6a
	ylAB3/iy4wGsmXYDsFuTPmmMLE4iAwyD0+yF7637KtRCt2KX+pBirk/UXSLS8rd8
	CGs4wDobtb39d0TzBoAjBXM9ZDo35LAnzkdEUolKMPuO7Kk/MphhDEh4GtiARifF
	3/5Hnke480OQb8MxcyVBrwpmib9lsg3xucnFg2d1/eBak7/0cYhOVzxAKnhrZM91
	yj3l9AA245j7XZTtsfQWjmajcEXM7oWxl7MJytvF24tfQ8ZdSFvMDVt+ouL6tg3M
	7cUoliXjUGRLJRBVqG7BJgUxWnGZmGL4wmaZZgXIKRyo6Be5n4Upejb5HQaunVTA
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcab3sdbs-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 15:01:44 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7EJXOI1641648;
	Mon, 7 Dec 2026 15:01:43 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcwavntag-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 15:01:43 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7F1hcj3277448
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 15:01:43 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 2BCB158068;
	Mon,  7 Dec 2026 15:01:43 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9A87758056;
	Mon,  7 Dec 2026 15:01:42 +0000 (GMT)
Received: from li-43857255-d5e6-4659-90f1-fc5cee4750ad.ibm.com (unknown [9.61.161.253])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 15:01:42 +0000 (GMT)
Message-ID: <865f390a557448c07f820b625668befdc3266f52.camel@linux.ibm.com>
Subject: Re: [RFC PATCH 1/8] pkcs7: don't cache a failed digest in
 pkcs7_digest()
From: Mimi Zohar <zohar@linux.ibm.com>
To: Bruno Meneguele <bmeneg@redhat.com>, linux-integrity@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, keyrings@vger.kernel.org,
        roberto.sassu@huawei.com, dhowells@redhat.com, bauerman@linux.ibm.com,
        stable@vger.kernel.org
In-Reply-To: <20261127025912.1383750-2-bmeneg@redhat.com>
References: <20261127025912.1383750-1-bmeneg@redhat.com>
	 <20261127025912.1383750-2-bmeneg@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 10:01:42 -0500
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0OSBTYWx0ZWRfX7sTq2cxesIbB
 E9SlDqcwRaiuLglwi8wNFE7ihatuhxM/Tg/zNawm6W7gl3Jwtufmjf5GWDSotksHW8Os8vhKjP3
 l0JsYOSSzIw3qPxejBXogsUG2Xwo7BHltKXWcHjESbuTF/7JBgtqhz6Yk4/XCVZ6k7pyfZt2RWR
 mhSNX7aXeJL5NFQuk/9gyBHpZ159C5yZsiD8wrAv6JBb+48HiQkkWZQbC5NWuHIh2g5S/1R0sxQ
 tNBul7oJA7NC0TzMe3tM1IQDS/LpdKMK2nvqwGBsStYSKMJqGCNI2J6BRPREczcexPfK3nACbZR
 cHpw8p1rQ6OdhB2aUq7NKKvfsIyyZBeDegTjGMm5K66TCbvC4URHpLOi1RMSUrsiTYRCJKlHxoG
 qLvTsn2TFae67rMmEHfrriab3VFTt3bjiY2ZAsouYqt/io4ab2LUGSrk9e+a7KuKqfQZ2zZnfeJ
 L7I4JfqkBUkF3G5kNPw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0OSBTYWx0ZWRfX7ppybxnx2vyq
 b/oM/ACa2AW+MYrezRkyj+DxhKfNSwFeGzPAIEnXYZhoCGxcrKGLTh5mTcI8Y0y/dpfPuQSY+uQ
 taZ+HTThrVpUTQKnn2kbxhkAAcJ4vyo=
X-Proofpoint-GUID: 0j8m03eBV2-bm5mB7s2jdPjUZmz_QThO
X-Authority-Analysis: v=2.4 cv=IsKL47/g c=1 sm=1 tr=0 ts=6b16ca58 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VwQbUJbxAAAA:8
 a=20KFwNOVAAAA:8 a=VnNF1IyMAAAA:8 a=TjlCVVK5Kas_bjVhSscA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: 0j8m03eBV2-bm5mB7s2jdPjUZmz_QThO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0 lowpriorityscore=0
 adultscore=0 phishscore=0 suspectscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070049

On Thu, 2026-11-26 at 23:59 -0300, Bruno Meneguele wrote:
> The pkcs7_digest() function error path leaves sig->m allocated when
> messageDigest attribute doesn't match the content or the digest calculati=
on
> fails. Considering it can be called more than once for the same signer, a
> second call after the first failed would have sig->m incorrectly set and
> would skip any further check as a successful calculation.
>=20
> One example of user is IMA, which hits it when measuring first and then
> appraising a file module signature. With that, free and clear sig->m on
> failure, so every call repeats the checks.
>=20
> Fixes: e201af16d1ec ("PKCS#7: Introduce pkcs7_get_digest()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Bruno Meneguele <bmeneg@redhat.com>

Reviewed-by: Mimi Zohar <zohar@linux.ibm.com>

> ---
>  crypto/asymmetric_keys/pkcs7_verify.c | 5 +++++
>  1 file changed, 5 insertions(+)
>=20
> diff --git a/crypto/asymmetric_keys/pkcs7_verify.c b/crypto/asymmetric_ke=
ys/pkcs7_verify.c
> index 474e2c1ae21b..356570b6d6aa 100644
> --- a/crypto/asymmetric_keys/pkcs7_verify.c
> +++ b/crypto/asymmetric_keys/pkcs7_verify.c
> @@ -131,6 +131,11 @@ static int pkcs7_digest(struct pkcs7_message *pkcs7,
>  =09kfree(desc);
>  error_no_desc:
>  =09crypto_free_shash(tfm);
> +=09if (ret && sig->m_free) {
> +=09=09kfree(sig->m);
> +=09=09sig->m =3D NULL;
> +=09=09sig->m_free =3D false;
> +=09}
>  =09kleave(" =3D %d", ret);
>  =09return ret;
>  }
