Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681590;
	b=OcEdXqj7k1rtQ4GNvnlWOSN+d/CjXgErZvYAaF8iMtSZCgezA9qZBcfFStnheLYDsx0a
	 S5UYR7D1OjuwzzYIKE7A14aYelTR5i6tyj8hHgb8jmwsG2GnZHSsZJr1BUKSwYF4xSoy7
	 1VBKB6yeyCdL1e907xSg1N+EcaEW+YOb/BJzDivUbni319nrJYsohBdS+j+8kcKJXXp6L
	 TIpU0rsmLd5whCxR8lBTyKIKh+BGQZAVd5+BB7XOVGr+3f6nRkb8Bos0cU0BeyxnKv6uN
	 qbL133gb10NIjF5GQCKeWGZK0WZiAoEiNpGiiHqhmxQtPy2p1KzZxTC5x4WLpQ9kANA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681590;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-TM-AS-GCONF:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HlpDI3vOQ+hIVTrUKPMQgXUaRW6p2orhhsJyKg/5h7Q=;
	b=yiOBACokX3fgvj+bBZMEkYPLCPm0b0K+LdMiEFDbA/UmKpZ3vntSCSKbUxgRolZW4jDk
	 Ipkk3kB3EzjWOD1EJkOfwojsRWYGOYvyqWjcZqaxAb664u1gDnqKGLtB4qsdkMmdJYsDb
	 r61OThxoaTn6wrb9c2KOKCsCB9ToCKZIX7lzkhBBWk/DsvRSQEG3XJGdP+JmXVzrMKiOB
	 iT5d2iV9tR1bzQnBQGzB+WUvLSLsHnCyRwlnd2clvcn7l4mVzGS90aox0XpT0HE3+JgDz
	 SNkTQnt7NpRe6x75yBEo0yCC21Rtj7fzYuTrnXa+YyplRMyz2gDG4RJk4HPOs0aBn4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=l4yd1Lm3;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A527C606A334;
	Mon,  7 Dec 2026 22:13:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A527C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=l4yd1Lm3
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JV0UR3015997;
	Mon, 7 Dec 2026 22:12:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=HlpDI3
	vOQ+hIVTrUKPMQgXUaRW6p2orhhsJyKg/5h7Q=; b=l4yd1Lm3m8kFJ3Od2YmjaJ
	l+fzvRjdWdgq4duuHd1nyO5IeNmtlLoJDwGFWjKrfaOIY4GLFbRikeahlY+kq97O
	pCHfBP2GnYAtbNthEj4HO5bjXbT82oX7fSZggAC3feq0IRe3H413DMCtHy9Xvp8D
	9Wt6S0bOv9Sa+x/l8jCQ0uzTZ1psLm5oSBC3DKJlpi5BKVSxCCTlRXeICQeEX6gI
	hst6hulKN/xIRj/LN1kwOCi01ZjjI/ZO+xngCDvOSiDrN6naXcpF3f8uzns77iyM
	DIS50UXJeiDEux79olHgFx1fNkACAwI0sPDHfWYSLlVNJOJxIsm/sq6hPyjur4UA
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jc92cay8a-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 22:12:46 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7LbqOU3029576;
	Mon, 7 Dec 2026 22:12:45 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcymxqrfs-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 22:12:45 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7MCiY48979370
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 22:12:44 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5FA5658064;
	Mon,  7 Dec 2026 22:12:44 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id BBF3E5805A;
	Mon,  7 Dec 2026 22:12:43 +0000 (GMT)
Received: from li-43857255-d5e6-4659-90f1-fc5cee4750ad.ibm.com (unknown [9.61.17.198])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 22:12:43 +0000 (GMT)
Message-ID: <eb6209c23ee1b127b17901f53884ffe901bb1e7a.camel@linux.ibm.com>
Subject: Re: [RFC PATCH 5/8] ima: record data-signing algorithms by name in
 'd-modsig'
From: Mimi Zohar <zohar@linux.ibm.com>
To: Bruno Meneguele <bmeneg@redhat.com>, linux-integrity@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, keyrings@vger.kernel.org,
        roberto.sassu@huawei.com, dhowells@redhat.com, bauerman@linux.ibm.com
In-Reply-To: <DNETKLTF7K1T.17L08VPJ14O3G@redhat.com>
References: <20261127025912.1383750-1-bmeneg@redhat.com>
	 <20261127025912.1383750-6-bmeneg@redhat.com>
	 <5fa765fb2576f4e06195f888c86afe226d103582.camel@linux.ibm.com>
	 <DNETKLTF7K1T.17L08VPJ14O3G@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 17:12:43 -0500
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
X-Authority-Analysis: v=2.4 cv=eYao7LEH c=1 sm=1 tr=0 ts=6b172f5e cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=e5_un94kkh0ag6WtW_8A:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: qWFCRgWOzFNTDCjPZ4z02iekKPdX0jVD
X-Proofpoint-GUID: qWFCRgWOzFNTDCjPZ4z02iekKPdX0jVD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA3NyBTYWx0ZWRfX2KRoA6h4oPNW
 x7okAZJ+0LTNC2o3BXbpA3HFdAZcfNVSd3Ay2DLGd3b+d1QiFlZvQMPgGx60c8uny+YqEeI2Wn0
 Big8OLgIctN66J0csTvJIQevt2/qBpw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA3NyBTYWx0ZWRfX8h+t+HdtOACL
 4G9OeJI35WIYM8sBkliiiLhI1oowppxywYn7Oecd4CYxd8xGbZHKcgbEPnc8spcZm2AaoOYA+bd
 r6b5Crz56nwHsGs5VQalrUdhzNeOnGI448hG2651ptECP5pYmoa6REkNdz8byasLMNQ9F0asP9P
 R6kbU6DSMgu1m1D2bKG7KU+Wz6Y9/2gWKmnOVqz9A+HkIuIe4c4uzfB15xSE2R/z5+8KehpIxXU
 kN/7hF0JOk8G5bz+GN7/C8zVF0f0lI0b0UklHZ1fcQBKwf8OMm/pfSKGBqUNVRCJbnPZfALmxeQ
 K6DsDpJPwPlW++i+f1rcQ8+nl6OINRU95VDlzbKQtaMH5hcxXamDyZ+vvParlZhe5aAk6AmBYA1
 u0sP2lwiPb8jQ44/nLRmnuX8VxvsUVK36u/OMYOzUtTAPFG+u46C+4JDY1Y9UzAwF2jm78PRnJj
 yCglW3Bq/HKyA00vrIw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 adultscore=0
 clxscore=1015 spamscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070077

On Mon, 2026-12-07 at 18:31 -0300, Bruno Meneguele wrote:
> On Mon Dec 7, 2026 at 12:03 PM -03, Mimi Zohar wrote:
[...]

> > > @@ -451,6 +454,44 @@ int ima_eventdigest_ngv2_init(struct ima_event_d=
ata *event_data,
> > >  =09=09=09=09=09   field_data);
> > >  }
> > >=20
> > > +/*
> > > + * ima_modsig_digest_entry - encode the content digest of one modsig=
 signer
> > > + * @modsig: the appended signature
> > > + * @index: zero-based index of the signer
> > > + * @entry: output buffer
> > > + *
> > > + * The entry has the DATA_FMT_DIGEST_WITH_ALGO format. A signer whos=
e algorithm
> > > + * signs the data directly (eg. ML-DSA) is recorded by the name of t=
hat
> > > + * algorithm instead, with empty digest (eg. "mldsa65:"), regardless=
 of
> > > + * authenticated attributes being present or not.
> > > + *
> > > + * Return: the entry length on success, a negative error code otherw=
ise.
> > > + */
> > > +static int ima_modsig_digest_entry(const struct modsig *modsig,
> > > +=09=09=09=09   unsigned int index, u8 *entry)
> > > +{
> > > +=09const char *sig_algo;
> > > +=09enum hash_algo algo;
> > > +=09const u8 *digest;
> > > +=09u32 size;
> > > +=09int len, rc;
> > > +
> > > +=09rc =3D ima_get_modsig_digest(modsig, index, &algo, &digest, &size=
,
> > > +=09=09=09=09   &sig_algo);
> > > +=09if (rc)
> > > +=09=09return rc;
> > > +
> > > +=09if (sig_algo)
> > > +=09=09return sprintf(entry, "%s:", sig_algo) + 1;
> > > +
> > > +=09if (algo >=3D HASH_ALGO__LAST || !size || size > IMA_MAX_DIGEST_S=
IZE)
> > > +=09=09return -EINVAL;
> >=20
> > Please test the digest first, so that a signer with authenticated
> > attributes is recorded as <hash algo>:<digest>.  The signature algorith=
m
> > name would be used only when there is no digest.
> >=20
>=20
> My goal was to keep what verifiers can rely on today: a d-modsig value th=
at can
> be matched directly against the modsig's signature block.
>=20
> With direct data algorithms, the signature covers the whole AuthAttrs blo=
ck, not
> messageDigest alone, so a verifier checking the signature has to use that=
 block
> anyway and messageDigest in d-modsig doesn't really help much. Verifiers =
that
> today rely on a "sha512:<digest>" value as the signed content hash would =
have to
> start looking at modsig first.
>=20
> In other words, with this patch as-is, "<hash_algo>:<digest>" always mean=
s the
> signature covers that digest, while "<sig_algo>:" means the verifier need=
s to do
> additional work with the modsig field. Recording messageDigest makes
> "<hash_algo>:<digest>" mean either one, depending on the signer's algorit=
hm and
> the OpenSSL version used with sign-file.
>=20
> That said, I see the parallel with sigv3 and if you prefer d-modsig to al=
ways
> hold the content digest when there is one, I'm fine changing it, and I'll=
 add to
> IMA-templates doc that the signature may cover it through the authenticat=
ed
> attributes.

'd-modsig' is documented as the digest of the file without the appended mod=
sig,
and it's what a verifier uses to validate the appended signature from the
measurement list, since 'd-ng' includes the signature.  With authenticated
attributes, the digest contained in the modsig is the messageDigest attribu=
te,
so that is what 'd-modsig' should hold.  A verifier can then check that it
matches the attribute and that the signature covers the attributes.  It is =
also
the hash that 8/8 checks against the blacklist, so the value measured shoul=
d be
the one that gets blacklisted.

Yes, please record the digest whenever there is one, and document in IMA-
templates.rst that the signature may cover it through the authenticated
attributes.

thanks,

Mimi
>=20
