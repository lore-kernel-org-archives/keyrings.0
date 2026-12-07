Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655896;
	b=Y7KejXrscRb+FyQSBtHXXJ97PpO5OHRyE3YU6/Oua2P3pL/OK/4Jv9+aI9vCb4zyYgm4
	 90KlDMPlkvFlZRpq4ciEgP4TwIO5ahghvFz9wcSI4S5EdDlzjXO8b1UCjN7xGkORi5zKr
	 2r+2HoCK6FMJv+AD9yP/AkxzMCn+dOeOs1VelQDf498+zvvtmLm48NUqWJxgaZUCKsxOA
	 DMnGbcqJnWyGNZzp6yMaF0e+wShn7EgLTA8bw1hX0yzoBN6vD3K/jpC4K1mFADVu5v2py
	 y6AA9j47sEQB34jmavAfBAz7GQJMSiMnT4/i+xutQtk7P2RE1xcxrigBPoMHYLEVqSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655896;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=s1KWcSx7JSCvqFNwbokY2by/mvkyUGMed/kyb+4mXqY=;
	b=yIwnvC7P5YD81bm+Lpi9Kr9IsABAcCTi5iPEVK95BP+riIDCkvUNA6i8E+F7SFnNqBzZ
	 Uy5lQiXmA+g4J4ILXh+OOcEWe/F0jqhGAmwlDuA6NWucEJ0KAv8AegE9c5FieVVHT3wI9
	 PBDw+B2ixeBVFrX769CNNun6AnuIzr91XAyGIHLZX4Bi+FlWAkRKHg81E7JA41nAuJP7Y
	 cjuMmn5Y19mAuHKNPhw17/YGYMoqL/sTaAD+ogP2Ld6EO0ooLu662gonUDYnSPYyzqNd9
	 9epkaZddMwVmptqYVcWMjYtJI4Qk+Q2fSwgrUBsTDKBaam9Nu/+JTSc4gUfgSes2KDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ZfxSwct1;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1034606A322;
	Mon,  7 Dec 2026 15:04:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1034606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ZfxSwct1
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AUDm61924303;
	Mon, 7 Dec 2026 15:04:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=s1KWcS
	x7JSCvqFNwbokY2by/mvkyUGMed/kyb+4mXqY=; b=ZfxSwct16tw/tWk08srnLZ
	s6VdTzTagzbl/DMA9A6OE4ZyRQEQ7k/9MBIQvkSU+KqgSGjnFJ2lNJLM26maBThh
	mg82MRf//tGqtUyuhk5wK03NdbGltbFnii9SBNgjZAKNeU+e4SpN4NCFsaU5qU8G
	q/qesCA8tEML7wDNu8GHFEXUks8HUL4uYNgcwh80h+yHBRu1o1K3t7JNxXikDKKV
	9/MBjUDUtEz4z86kaMoqlV5Wq9mAFmp092hHwil4YBASp+8XFgI5Hm2/UfbAeUW2
	OMix4vvZm0XMP6ijjZPCOIuvrftjyCqkKtxcVYO2PPrpP0xJqCWibXbnozj4bfzg
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcab3sdyh-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 15:04:38 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7EP6LM3798878;
	Mon, 7 Dec 2026 15:04:37 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcwxk5rq2-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 15:04:37 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com [10.39.53.229])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7F4bjD32834202
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 15:04:37 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5B7485805B;
	Mon,  7 Dec 2026 15:04:37 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8B87E58059;
	Mon,  7 Dec 2026 15:04:36 +0000 (GMT)
Received: from li-43857255-d5e6-4659-90f1-fc5cee4750ad.ibm.com (unknown [9.61.161.253])
	by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 15:04:36 +0000 (GMT)
Message-ID: <d8d9686b5462d8a39716c9f60c416738298a50eb.camel@linux.ibm.com>
Subject: Re: [RFC PATCH 6/8] ima: add the 'd-modsig-list' template field
From: Mimi Zohar <zohar@linux.ibm.com>
To: Bruno Meneguele <bmeneg@redhat.com>, linux-integrity@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, keyrings@vger.kernel.org,
        roberto.sassu@huawei.com, dhowells@redhat.com, bauerman@linux.ibm.com
In-Reply-To: <20261127025912.1383750-7-bmeneg@redhat.com>
References: <20261127025912.1383750-1-bmeneg@redhat.com>
	 <20261127025912.1383750-7-bmeneg@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 10:04:36 -0500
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0OSBTYWx0ZWRfX+qR1oM2FalG9
 w8BiPBHhIEzryCOfxujbyXO7GsA4DJ67U25JDvpSb+lZLo35CIyn6qrdFsL9IvzQx9PrPhvHLwh
 ai/SBmVguI8q4X2IuMBsO4aL8csXvLGOIfloVXcSXghYHGOtHZFtmAvMmcMEmhT93DJ6K5KCb4V
 oZaEfHPLAS1ApgSp5BCiL3/ju0W/nOXa5aWpdJDbpfWbZuARh23am0GnXXAhrVWEhrRkEPVNMkg
 CNcQR0+kJIx0kHH14lJ4OBc5wbFXoW3pY4zL9t3GVCu84dBCigPDOiFu0wGvWA0p/EsxB7Q8iar
 K+bhleC+9om6Nn3Z4xMUgSRfnrzDmemHXVQasULT5KLnXp71XRoxsCnvnvHJMATT/6cjCRweMtH
 n/097DNtfPyedxKeR5UN8idnqgdMs5khcXe2CcUMESNY3tUwZgyttmVy1j/5QJZ6KJRo7I+kDoz
 MBlzJPZNDqsbGrEKsig==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0OSBTYWx0ZWRfXxd2l7I1phpCh
 kKkMm1TnPDJZPMMb7CwyLn6z3pLDV9/lq2xIuVbiL/YAElFngeu4l9oQSrJeBE50IHynaKrudLY
 TGde9uVdGe3BdDJ7XMBpYGio3iSicC8=
X-Proofpoint-GUID: bmstN6FDqXNGVIIhRIpV_8Hv_Od1510T
X-Authority-Analysis: v=2.4 cv=IsKL47/g c=1 sm=1 tr=0 ts=6b16cb06 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=zRaIf1ksTreNZNfAqHgA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: bmstN6FDqXNGVIIhRIpV_8Hv_Od1510T
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0 lowpriorityscore=0
 adultscore=0 phishscore=0 suspectscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070049

Hi Bruno,

On Thu, 2026-11-26 at 23:59 -0300, Bruno Meneguele wrote:
[...]

> @@ -524,6 +558,75 @@ int ima_eventdigest_modsig_init(struct ima_event_dat=
a *event_data,
>  =09=09=09=09=09     field_data);
>  }
> =20
> +/*
> + *  ima_eventdigest_modsig_list_init - add the content digest of each mo=
dsig
> + *  signer to the template data.
> + *
> + *  Unlike 'd-modsig', this field describes an appended signature with a=
ny
> + *  number of signers, which may use different algorithms. It is a table=
 as
> + *  follows:
> + *
> + *      <u32 count> x (<u32 entry_len><entry>)
> + *
> + *  with one entry per signer, in the order of the 'modsig' field, so en=
try i
> + *  describes signer i, and with the pair <entry_len><entry> repeating <=
count>
> + *  times.
> + *
> + *  An entry has the 'd-modsig' format, see ima_modsig_digest_entry().
> + */
> +int ima_eventdigest_modsig_list_init(struct ima_event_data *event_data,
> +=09=09=09=09     struct ima_field_data *field_data)
> +{
> +=09unsigned int count, i, err_count =3D 0;
> +=09int len, rc;
> +=09size_t buf_len;
> +=09u8 *buf, *p;
> +=09u32 val;
> +
> +=09if (!event_data->modsig)
> +=09=09return 0;
> +
> +=09count =3D ima_get_modsig_signer_count(event_data->modsig);
> +=09if (!count)
> +=09=09return 0;
> +
> +=09buf_len =3D size_add(sizeof(u32),
> +=09=09=09   size_mul(count, sizeof(u32) +
> +=09=09=09=09    IMA_MAX_DIGEST_ENTRY_SIZE - DIGEST_TYPE_NAME_LEN_MAX));
> +=09buf =3D kmalloc(buf_len, GFP_KERNEL);

The number of appended signatures, and their types, are provided by whoever
signed the file.  Is there a limit on the number of signers?

> +=09if (!buf)
> +=09=09return -ENOMEM;
> +
> +=09p =3D buf;
> +=09val =3D ima_canonical_fmt ? (__force u32)cpu_to_le32(count) : count;
> +=09memcpy(p, &val, sizeof(val));
> +=09p +=3D sizeof(u32);
> +
> +=09for (i =3D 0; i < count; i++) {
> +=09=09len =3D ima_modsig_digest_entry(event_data->modsig, i,
> +=09=09=09=09=09      p + sizeof(u32));
> +=09=09if (len < 0) {
> +=09=09=09/* Keep walking signers' list, even on failure, to
> +=09=09=09 * maintain allignament with modsig.
> +=09=09=09 */
> +=09=09=09rc =3D len;
> +=09=09=09len =3D 0;
> +=09=09=09err_count++;
> +=09=09}
> +
> +=09=09val =3D ima_canonical_fmt ? (__force u32)cpu_to_le32(len) : len;
> +=09=09memcpy(p, &val, sizeof(val));
> +=09=09p +=3D sizeof(u32) + len;
> +=09}
> +
> +=09/* Like 'd-modsig', don't measure if the list has only bad digests */
> +=09if (err_count < count)
> +=09=09rc =3D ima_write_template_field_data(buf, p - buf, DATA_FMT_HEX,
> +=09=09=09=09=09=09   field_data);

The empty entries keep the list aligned with the signers in modsig.  The
measurement is dropped only when an entry couldn't be created for any
signer.  Why not still measure in that case?  Dropping it means the file
is loaded without a measurement, and the modsig field would still let a
verifier see the signers.  Failing makes sense for -ENOMEM, but not for a
bad digest.

thanks,

Mimi

> +=09kfree(buf);
> +=09return rc;
> +}
> +
>  static int ima_eventname_init_common(struct ima_event_data *event_data,
>  =09=09=09=09     struct ima_field_data *field_data,
>  =09=09=09=09     bool size_limit)
