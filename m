Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660919;
	b=iY5AWP+VUJeQzQeJ+79EeIHlHrKXkKsn+QkGIsV191G4ysMGfmC/1XnLzlAJbXuFqxsh
	 VKBsU9Z6H66BD7dUNN8I2vWQrB9ymPIoO41CiBWnCdr2SRTZ9+NuzgoEfw/fO7ya6bGKm
	 Xa4r5kJ7L2nmsS0yxk1MQ5i7kG0jXFOQAGr/MY83sXglD0hdARvLM7ZVky9Oc3MBBOAKa
	 uAhbDp3ZINVSXW0MXGsi0jMlT/HXO6cr+pVY7ev5TmrkUkPkvV5yYyb1gwekdiJzrX0h6
	 XrqeaR51qY5WdMLveDtkLQoDJu0oSZDToMFc5bdYQiC7yzWkZh97ex/0cP+RRqG+jog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660919;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-TM-AS-GCONF:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=5zG+V4hb+gieeFLJoF2Ivvktrm8LIx0otURQCgDogX8=;
	b=pVTCdk8Ogzs85HqAd0Enku9OosoRjqpQuHtCv92PWrpUnhZE4mreaQY6+0djt/Lw00NL
	 fUg4gWriN4WsAQymhDf3w8Bk/pX54kA7w8owv+J76MW/0Nf/SfCKnCkhTqJ22azbvtC2E
	 anXiu9QvArSydhht2wnjUqEzm3Jk2MX1r7L4YmQ9b4owDCc5/bIRQcX7NgqxE8K1s1TWc
	 aoEPY0dlG/ZYh2mSeQVi+WydeqB0cVSC7b3OyhsfnjCP+I12o5pCizYtwR8MLYZOm4NY5
	 ifiTo4DDmxibNEh5rGUMwMz4fEN0ruqxVcy2zDRjD30ZLg7j5/pVP5GYU+QEAqFYSYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=FSQaki6z;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AA4A606A31D;
	Mon,  7 Dec 2026 16:28:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AA4A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=FSQaki6z
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7FUitJ2537201;
	Mon, 7 Dec 2026 16:28:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=5zG+V4
	hb+gieeFLJoF2Ivvktrm8LIx0otURQCgDogX8=; b=FSQaki6zMAxKwtYVl/dqJu
	m34upsR7RAScK63vMj7QZhJGh6xGSi/4TIBY9Hi5K1bWe8IOJaRDzBXzrJ0UjuqZ
	n4dyPLVcIke3d2lDykv81k5T4tII303AHfvINR73tqhrY/O4Y2sf12qxHl0UHlo7
	eKTXiSdT++75eS4hnkpU7RmqrGR3XepBSeSfMi9ARchT+gNk9rMNqvNCAEFSEFnu
	GwIam3ZHMKJ15yMygLfMGWb2jwvcA2lbk0Zig32gQqeZJ+/ocVmPbzqHcSj3XE8/
	qeyEZG7heqTrq4BJws7kmvZfveFzDtbbceNl2qGGVcl6K3CIAzGQUVBfMr6Y9yKA
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca8s1n5m-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 16:28:27 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7FYIZt2618802;
	Mon, 7 Dec 2026 16:28:27 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcvxpp5ah-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 16:28:27 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7GSQCt19596002
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 16:28:26 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 62DA65805A;
	Mon,  7 Dec 2026 16:28:26 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9F05558054;
	Mon,  7 Dec 2026 16:28:25 +0000 (GMT)
Received: from li-43857255-d5e6-4659-90f1-fc5cee4750ad.ibm.com (unknown [9.61.91.14])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 16:28:25 +0000 (GMT)
Message-ID: <1cec199334d7e74cb8bfea78807a645c71275a20.camel@linux.ibm.com>
Subject: Re: [RFC PATCH 8/8] ima: check the digest of every modsig signer
 against the blacklist
From: Mimi Zohar <zohar@linux.ibm.com>
To: Bruno Meneguele <bmeneg@redhat.com>, linux-integrity@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, keyrings@vger.kernel.org,
        roberto.sassu@huawei.com, dhowells@redhat.com, bauerman@linux.ibm.com
In-Reply-To: <20261127025912.1383750-9-bmeneg@redhat.com>
References: <20261127025912.1383750-1-bmeneg@redhat.com>
	 <20261127025912.1383750-9-bmeneg@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 11:28:25 -0500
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
X-Authority-Analysis: v=2.4 cv=KqjYSmWN c=1 sm=1 tr=0 ts=6b16deab cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=6UwJnhgSJ6NV1iK7:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22
 a=20KFwNOVAAAA:8 a=5Hyw7Bh4U64kzcuag5IA:9 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10
 a=ZXulRonScM0A:10
X-Proofpoint-GUID: ChAMyjlNDT-TbRxRw3oBgDbkSxfN1udp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1MyBTYWx0ZWRfX3VqFXg87m04b
 YQ2OYpmuM6ZLn1IRPE7l5eZngcoA0PmWOZX6A8/S9j7nkh28Lw5cK0QWmYFRPsFqoMzJSqqrRYS
 lTdgLJ1dzOWHO8B8ZeLgI2kk7nexaHmCCpMSTk1bXPhirY+3bBhEAjZNFn4B8PEvqSXB+zdTryQ
 ACjiRrn0s3MgObHf6ZgFn6QTUZbjKFUXsijieO1whnCYG4DCzyMv5sSk2Gyltxyx76V/iETuejO
 sPkeRKvNQut3YSjHpAgsccDoGP/BQ9fcqgS32RxPL7oaMI/wX9hg/17UmAbjwytrD1ObEzm5+ta
 8jC3mjwpO/4aBvKKlAKs10aWeNKy23MsFQMSaUSuDtYL16mB1p5T49uHRuhwBJdoungAxZqmdvI
 0AUYsWRRdedtanERwu1x67+bRxbEcn9nHhvO/QRm2DjIUDBbuIvAZf8gqlHolN7iEzBw/Q+sKlL
 y4ftBWA2DKrCJll7UBQ==
X-Proofpoint-ORIG-GUID: ChAMyjlNDT-TbRxRw3oBgDbkSxfN1udp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1MyBTYWx0ZWRfX05sJTygXLzMo
 P71qXeXHrr961U9fMq34N7k8BSjdtmEN2H4k337JhlA4GoTlnipEZGznm7ucYZQeKgbLLACNc8B
 D7+AeJ3TNmlTpm3/ltYU2S23vWgij0I=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 clxscore=1015 spamscore=0 malwarescore=0
 bulkscore=0 lowpriorityscore=0 phishscore=0 priorityscore=1501
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070053

On Thu, 2026-11-26 at 23:59 -0300, Bruno Meneguele wrote:
> When checking the binary blacklist, traverse every signer content digest
> appended to the file. If one digest fails (-EPERM), the content is deemed
> blocked.
>=20
> Signed-off-by: Bruno Meneguele <bmeneg@redhat.com>

Thanks, Bruno.  It would be worthwhile to mention here in the patch descrip=
tion
that signatures based on pure ML-DSA without authenticated attributes are
skipped, at least for now.

Mimi
