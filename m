Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796688452;
	b=nkuseYwJn+04kBqjGvdDG37glIE1JBC3LtmVUX7gNb8M13NNvdmu5ccTHqFrGZhidIvl
	 3uZZZx3s3lMkSKPtePKYMklhqM0os5ck+bDQ10AAF6ddx/fV7zIX7I3yu0Hiq7i9fH/Lt
	 aOle2yLas9OUafeszX0Xn55GDPlaO8psCek/mYnru51zq/7S1W5CF7lYllbvoW9m4Iv+w
	 SwznQ36LsNKpAHQNf7BJDifsIS3pCP71N5/RJ5S6ulp12+tBodXePE97zInZbwBv79KCY
	 UN75VOAFfwS7HIn8zJGvB8RxUIkHYxbpygQUiVJYoE5Mmq37Pfd9xgWqGHP5tww1urA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796688452;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-TM-AS-GCONF:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=87R5INTl76E0bdj2BmsbH7JUDvOQ3aT+N65eD3G2bt0=;
	b=M4PMi/MDR3+btGYwX0hufZxn5gdNOt+8JIgw0Z6jawVzLWaRxof7Gxv2lhhcKrPRbG25
	 I8Ex6dn2+CHxgPvsXber8n6TXyV+EvWrqS5FFRtjOv4Pm0t3jS9MWiqStntFzRh5dwAtY
	 wmxfV7HTW1Payh09jpMQyf0X3ZF0/wCwBjjYbe18rJFtPXkbtAyIUzIQreSzw5fYRtB6K
	 Uf4B10vV4J9eg21voZYahd5wV+ISQskwkiz5BLRcvqpJkiG2OkyyR5j7HLuN5GVufxcTx
	 otBgfK/4+0cZdVo8tgSgykM1Uo52enH0C+NWGaF2bCInm/hQ7uqeI6JfrH4LyKQbPYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=lyWBy7Pa;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F22F606A32D;
	Tue,  8 Dec 2026 00:07:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F22F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=lyWBy7Pa
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JUouW3033213;
	Tue, 8 Dec 2026 00:07:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=87R5IN
	Tl76E0bdj2BmsbH7JUDvOQ3aT+N65eD3G2bt0=; b=lyWBy7PaneqlPsELH3i6KR
	DoGMln6M3cy4m2DwyMqJGCXjCLxAZ4AnwwrZDFJ6ql/a81JgYYrqYsZwnnXr+Dc+
	RWlE0iH9hrZV+vMTYOxY6nBRkD881VaObl6Ua9Uf0OUcrqP9neLUiCryQl/ZwVS7
	ChGATTolny3laWZtFEbBuB2K+nLvzIl7oolhdb552mlFzwj8eJI56ca9SqRrqzJG
	AbC12GZPEq3x8bEnzF8+Nvph9NooLgA6w9yQzgwmfOfk31aaORWNDBhIP6N0SLIG
	Mac3hhMFKODuCeFwJ/VepZb77RSJj3T+GvcRlxFIKTHXzWO2ZzJmTljJluqNjJpQ
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca8s35us-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 00:07:21 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7LZjif2272483;
	Tue, 8 Dec 2026 00:07:21 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcwavrdmc-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 00:07:21 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B807K1h31130284
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 00:07:20 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 553A058061;
	Tue,  8 Dec 2026 00:07:20 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9EA7058057;
	Tue,  8 Dec 2026 00:07:19 +0000 (GMT)
Received: from li-43857255-d5e6-4659-90f1-fc5cee4750ad.ibm.com (unknown [9.61.17.198])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 00:07:19 +0000 (GMT)
Message-ID: <1f3821c4a02c969b2e4ffb3f9108122054544609.camel@linux.ibm.com>
Subject: Re: [RFC PATCH 6/8] ima: add the 'd-modsig-list' template field
From: Mimi Zohar <zohar@linux.ibm.com>
To: Bruno Meneguele <bmeneg@redhat.com>, linux-integrity@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, keyrings@vger.kernel.org,
        roberto.sassu@huawei.com, dhowells@redhat.com, bauerman@linux.ibm.com
In-Reply-To: <DNEUEYII2FMS.19GUBTPVF1NBG@redhat.com>
References: <20261127025912.1383750-1-bmeneg@redhat.com>
	 <20261127025912.1383750-7-bmeneg@redhat.com>
	 <d8d9686b5462d8a39716c9f60c416738298a50eb.camel@linux.ibm.com>
	 <DNEUEYII2FMS.19GUBTPVF1NBG@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 19:07:19 -0500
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
X-Authority-Analysis: v=2.4 cv=KqjYSmWN c=1 sm=1 tr=0 ts=6b174a39 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=lGjh03RJQr421slBT7QA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: ni-lFvoGAPVV7xwNqvIMlKAi5wtXCVMl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA4NSBTYWx0ZWRfX/YlK7AIsNH5j
 qQFxEQNWkhSxFDouBlzeVNGqzc4I9iMxW2hr+vgk3mBmpNCWP9hCruqjOj6vjdpAAgcS5aC8Tjo
 /eoxEJc8nDbODto2krL0+WEGpnWiUclbcNXw9pJW2f7cfW7Z1Lk6mdvLb2X6a3W2gXiSFzq/Bsa
 1NQ2h7aryl4Ruq1s1/Wt/4NDi0sboR4CWZFx0X+GdF5Sqn/qjbh4+MdBvA1MuQ3cPAtZ1UEj53o
 pPFHFbDdXxTfKc/OxlcGW7FIMK+GKIHOX0/BDWwP5nlvhixUoWEfOe+6Oit6wwedbhKGKi74WPB
 ypw06LgTWWJ64WGGQZ4JTa2XZI/Lgjj2HFgyRPdczIRSuaMZtx30/ENBC/2Fuh3BLbXxvpmfLKY
 r8HNN6QEY9KRGhck4KUNsTv4FBgo/FzRujzmbjFlYGiagEzS6xav9dVcXJZsiv7dezrwfLQt6te
 qp94XOHHrdIoEIxnjcg==
X-Proofpoint-ORIG-GUID: ni-lFvoGAPVV7xwNqvIMlKAi5wtXCVMl
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA4NSBTYWx0ZWRfX2bqlj1lbWtVx
 CHQdwgsZiAFh0XZ7A3pWClsufuaA3LhBghPWJTSTlCwRHZ2FYG/6ejuUYClFKBcF7oGfTGxXeYf
 oJqGVd1f1aYHRq/s2Oc5H1NF0INKU1E=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 clxscore=1015 spamscore=0 malwarescore=0
 bulkscore=0 lowpriorityscore=0 phishscore=0 priorityscore=1501
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070085

On Mon, 2026-12-07 at 19:10 -0300, Bruno Meneguele wrote:
> On Mon Dec 7, 2026 at 12:04 PM -03, Mimi Zohar wrote:
> > Hi Bruno,
> >=20
> > On Thu, 2026-11-26 at 23:59 -0300, Bruno Meneguele wrote:
> > [...]
> >=20
> > > @@ -524,6 +558,75 @@ int ima_eventdigest_modsig_init(struct ima_event=
_data *event_data,
> > >  =09=09=09=09=09     field_data);
> > >  }
> > >=20
> > > +/*
> > > + *  ima_eventdigest_modsig_list_init - add the content digest of eac=
h modsig
> > > + *  signer to the template data.
> > > + *
> > > + *  Unlike 'd-modsig', this field describes an appended signature wi=
th any
> > > + *  number of signers, which may use different algorithms. It is a t=
able as
> > > + *  follows:
> > > + *
> > > + *      <u32 count> x (<u32 entry_len><entry>)
> > > + *
> > > + *  with one entry per signer, in the order of the 'modsig' field, s=
o entry i
> > > + *  describes signer i, and with the pair <entry_len><entry> repeati=
ng <count>
> > > + *  times.
> > > + *
> > > + *  An entry has the 'd-modsig' format, see ima_modsig_digest_entry(=
).
> > > + */
> > > +int ima_eventdigest_modsig_list_init(struct ima_event_data *event_da=
ta,
> > > +=09=09=09=09     struct ima_field_data *field_data)
> > > +{
> > > +=09unsigned int count, i, err_count =3D 0;
> > > +=09int len, rc;
> > > +=09size_t buf_len;
> > > +=09u8 *buf, *p;
> > > +=09u32 val;
> > > +
> > > +=09if (!event_data->modsig)
> > > +=09=09return 0;
> > > +
> > > +=09count =3D ima_get_modsig_signer_count(event_data->modsig);
> > > +=09if (!count)
> > > +=09=09return 0;
> > > +
> > > +=09buf_len =3D size_add(sizeof(u32),
> > > +=09=09=09   size_mul(count, sizeof(u32) +
> > > +=09=09=09=09    IMA_MAX_DIGEST_ENTRY_SIZE - DIGEST_TYPE_NAME_LEN_MAX=
));
> > > +=09buf =3D kmalloc(buf_len, GFP_KERNEL);
> >=20
> > The number of appended signatures, and their types, are provided by who=
ever
> > signed the file.  Is there a limit on the number of signers?
> >=20
>=20
> No. There is no official limit from the specification, neither from PKCS#=
7
> parser. It's limited by the signature length and, consequently, file size=
 only.

I'll leave it up to you to decide whether it makes sense to record only the
first few signers.  The full set is in modsig (e.g. "openssl cms -cmsout -i=
nform
DER -in sig.der -print" lists every signer).

Mimi

>=20
> > > +=09if (!buf)
> > > +=09=09return -ENOMEM;
> > > +
> > > +=09p =3D buf;
> > > +=09val =3D ima_canonical_fmt ? (__force u32)cpu_to_le32(count) : cou=
nt;
> > > +=09memcpy(p, &val, sizeof(val));
> > > +=09p +=3D sizeof(u32);
> > > +
> > > +=09for (i =3D 0; i < count; i++) {
> > > +=09=09len =3D ima_modsig_digest_entry(event_data->modsig, i,
> > > +=09=09=09=09=09      p + sizeof(u32));
> > > +=09=09if (len < 0) {
> > > +=09=09=09/* Keep walking signers' list, even on failure, to
> > > +=09=09=09 * maintain allignament with modsig.
> > > +=09=09=09 */
> > > +=09=09=09rc =3D len;
> > > +=09=09=09len =3D 0;
> > > +=09=09=09err_count++;
> > > +=09=09}
> > > +
> > > +=09=09val =3D ima_canonical_fmt ? (__force u32)cpu_to_le32(len) : le=
n;
> > > +=09=09memcpy(p, &val, sizeof(val));
> > > +=09=09p +=3D sizeof(u32) + len;
> > > +=09}
> > > +
> > > +=09/* Like 'd-modsig', don't measure if the list has only bad digest=
s */
> > > +=09if (err_count < count)
> > > +=09=09rc =3D ima_write_template_field_data(buf, p - buf, DATA_FMT_HE=
X,
> > > +=09=09=09=09=09=09   field_data);
> >=20
> > The empty entries keep the list aligned with the signers in modsig.  Th=
e
> > measurement is dropped only when an entry couldn't be created for any
> > signer.  Why not still measure in that case?  Dropping it means the fil=
e
> > is loaded without a measurement, and the modsig field would still let a
> > verifier see the signers.  Failing makes sense for -ENOMEM, but not for=
 a
> > bad digest.
> >=20
>=20
> That's precisely my cover letter question #1 and I agree with your point.
