Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825237;
	b=khewHhD/MU7GrCGyWhS+SjFR6NDXOQ1Vm6oa+I5Jd3NA+P3cmxojSafTh93GNltcyyhC
	 d1j14iSGmVwzDypDjDagMvUtgqIabKJ9pP+FJbmRMQB33jf0ulRSt6/nZW9SWwTYutdZR
	 CN5FOZI53WqPSGFtuYl3Qk+D9P/DOOIOxOZaaJqWEUHwze1/CVarWyCEBcig/VD4BGT+W
	 44BWDlW3I06PBN3MUF4IzJ0M9myqGQF3/9t8jsMqVxaKYdRvbZwJX+ZGRYPbWphMSs4/6
	 diA1KtZpULd/POQMEk+fsQ2TdpeWMSUApcqd5hXwXWF4TRIFhfhnvdqVtB7tMGLSoRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825237;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-TM-AS-GCONF:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=b1xmXdnh51p/tpV6yiXv4B8kcoKUxrHdOA6mc8OuPRE=;
	b=C3UJSDp3N9oSbAS4HDjvNwyVOIC4B9dHBr816zNjDlNh7QbTHnWw861v78X3a+ULeyOd
	 OuxF1s89ae/CspaF6EZVgqt+nzh4HqTONXawjiYV9BNnqcS2n+muinHq4Y84XIA5dMNhO
	 sQ9/hrO8HHZABruzZWA9AEqyslrv8WmseeYSqwg3EYRBBUx/nRXzJqMWSr2m9JsG22dFn
	 6QWKi36Pv1C8Ne4Siqol4PhMsQVK3obLSw3ENdbG/nQU6M5TjxMJa9qRfcroqGRX9Fb7m
	 DyKSCNkJqyEluBbxI1ibU1rV4d3yaR4Rh2RilEgtgtRxIbPCGnTNiT6tRaIQQsHgUNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=A3mSefV9;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6052606A31D;
	Wed,  9 Dec 2026 14:07:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6052606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=A3mSefV9
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AUgYU3495366;
	Wed, 9 Dec 2026 14:06:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=b1xmXd
	nh51p/tpV6yiXv4B8kcoKUxrHdOA6mc8OuPRE=; b=A3mSefV9Vx2I1Pd1mv1bxx
	iH0Rxvnpsn5waiSQq/AdlfkcDeXte+IrtPWom7ts/fmLXs4JK1tllUoSmH3Tio18
	kgScCSi0Wouspaf+lNBpTfFiuQ2P/xa0nxKfJbUVzOxzUkVypTmRZpbPOKnJJkGK
	1zB1dOUitmsIop++dWQfGg4BY6fB8qEoeRmHqNKxxU9wQh7/2/WDd78/3S6bZyBj
	fGeDo8RqblnbPR7VjosWXRv9AtTG58poUPcZenO+YBKGAkIyhOgAIa+kNeZgyJV+
	zBIeDl9HD99/fKUDsWmNiv0sveKjsNvDQPVajvnx0dXdqbckwOT4f4ACMRLBqh0g
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je71qgd7j-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 14:06:52 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AYG8x1413534;
	Wed, 9 Dec 2026 14:06:51 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jegf6n353-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 14:06:51 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com [10.39.53.229])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B9E6pvW50528736
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 9 Dec 2026 14:06:51 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 043985805D;
	Wed,  9 Dec 2026 14:06:51 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 04C5958058;
	Wed,  9 Dec 2026 14:06:50 +0000 (GMT)
Received: from li-43857255-d5e6-4659-90f1-fc5cee4750ad.ibm.com (unknown [9.61.101.221])
	by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  9 Dec 2026 14:06:49 +0000 (GMT)
Message-ID: <830b31b851e114fa5728c3b6549f461c3cce31ca.camel@linux.ibm.com>
Subject: Re: [PATCH 1/3] certs: blacklist: define skid: entries and add
 is_key_blacklisted()
From: Mimi Zohar <zohar@linux.ibm.com>
To: Bruno Meneguele <bmeneg@redhat.com>, linux-integrity@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>, David Howells
 <dhowells@redhat.com>,
        Roberto Sassu <roberto.sassu@huawei.com>,
        =?ISO-8859-1?Q?Micka=EBl_Sala=FCn?= <mic@digikod.net>,
        keyrings@vger.kernel.org, linux-kernel@vger.kernel.org,
        Eric Biggers	
 <ebiggers@kernel.org>
In-Reply-To: <DNB78EX2XOF9.1243PL8WAPS0R@redhat.com>
References: <20261106173149.707244-1-zohar@linux.ibm.com>
	 <20261106173149.707244-2-zohar@linux.ibm.com>
	 <DN66LCLCYBP5.O2KSAOOS8SYO@redhat.com>
	 <130326f3dc0cdccadb8577d411b0cd5645c70115.camel@linux.ibm.com>
	 <DNB78EX2XOF9.1243PL8WAPS0R@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Wed, 09 Dec 2026 09:06:49 -0500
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
X-Proofpoint-ORIG-GUID: 42JP21JA7lBZVqfQfU9coY4LReDjsIBb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MiBTYWx0ZWRfX+/BCabylCIPp
 xut5mgRPVhuCpgqv1FkWtkrBTiMjen0vLBG5LLAaKPVf2wT9OFbyGcIRs90xxqWZmlo5qPG/6lA
 P48jpc+pLmBrjAUJ9rtTIE6pp/pmKIVHmMm7MvbhIdVrKPQOhlTY6s2wF/3uuQ22IBQtW0GEdqt
 kjuwUDJ+pQ2+JzPsCgiiaGBZDHO82MUrse0d32mlYGHdFnUqNzIRURw4I89WDj2/4HfxiD7NoLS
 +KgDUcri6vEk0UJ9aaq4nAC9ACnjvPI48MTXOp/e/BqdlCNYXh5F1qZWNjR14ooTTlzcUqJlnqh
 cDjM3PeRQ/KFVzIGJ5d0mGlPRQf0Lib1WzGKdDZ/6yYqDoorsAk1Qr4+efoat4AzOpya1B5l2n9
 TY444Ebu88qGE7WeDYXezWm2LWVsFP0hB2xSg9mNorKwvhs28qau2DQBb/K3z06iobaNSelsHBm
 qUWIc89/Yv9D7ZUhxbQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MiBTYWx0ZWRfXxTY86V7IoMag
 hf5WyMcEyZ9pZMZ/eLo/QDa/tulubOBphyqAFAdVe543GJXuZkOLMAG4nT5gscuWbSGmakEb82e
 U/NB/DBvu5qU1tLfQecNrjYB91rLl8Q=
X-Proofpoint-GUID: 42JP21JA7lBZVqfQfU9coY4LReDjsIBb
X-Authority-Analysis: v=2.4 cv=EotHPicA c=1 sm=1 tr=0 ts=6b19607c cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8
 a=lNRcjYdqbt8SM5lyhd0A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 clxscore=1015 suspectscore=0 spamscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090052

On Thu, 2026-12-03 at 12:22 -0300, Bruno Meneguele wrote:
> On Wed Dec 2, 2026 at 7:18 PM -03, Mimi Zohar wrote:
> > On Fri, 2026-11-27 at 14:49 -0300, Bruno Meneguele wrote:
> > > On Fri Nov 6, 2026 at 2:31 PM -03, Mimi Zohar wrote:
> > > > A "tbs:" blacklist entry is only compared against certificates bein=
g
> > > > added to a keyring or presented in a signature chain, so it does no=
t
> > > > stop a key that is already loaded from being used as a trust anchor=
.
> > > >=20
> > > > Define a new "skid:<hex>" blacklist entry, holding a Subject Key
> > > > Identifier, and add is_key_blacklisted(), which looks up the SKID o=
f an
> > > > asymmetric key in the system blacklist.  Entries are added like "tb=
s:"
> > > > and "bin:" entries and are subject to CONFIG_SYSTEM_BLACKLIST_AUTH_=
UPDATE.
> > > >=20
> > > > blacklist_vet_description() now uses a prefix table, since the pref=
ixes
> > > > no longer all have the same length.  "tbs:" and "bin:" entries beha=
ve
> > > > as before.
> > > >=20
> > > > For example, to add an entry for a certificate (the signed string m=
ust
> > > > not include a trailing newline):
> > > >=20
> > > >   skid=3D$(openssl x509 -in cert.pem -noout -ext subjectKeyIdentifi=
er |
> > > >          sed -n '2s/[ :]//gp' | tr A-F a-f)
> > > >   printf 'skid:%s' "$skid" > skid.txt
> > > >   openssl smime -sign -binary -noattr -in skid.txt -signer signer.c=
rt \
> > > >           -inkey signer.key -outform DER -out skid.p7s
> > > >   keyctl padd blacklist "skid:$skid" %:.blacklist < skid.p7s
> > > >=20
> > > > The SKID is also the hex string in the description of the key on a
> > > > keyring, and its last four bytes are the key ID in the security.ima
> > > > xattr, so an entry is easy to correlate with the key it revokes:
> > > >=20
> > > >   # keyctl show %:.ima | grep 073d
> > > >   927946571 --als--v  0  0   \_ asymmetric: test signing key: b7809=
c3372a07fe87248dcec7ff047a40fb3073d
> > > >   # keyctl show %:.blacklist | grep skid
> > > >   1014808518 ----s--v 0  0   \_ blacklist: skid:b7809c3372a07fe8724=
8dcec7ff047a40fb3073d
> > > >=20
> > > > Signed-off-by: Mimi Zohar <zohar@linux.ibm.com>
> > > > ---
> > > > Changelog v1:
> > > > - Addressed Sashiko issues: drop Kconfig change, linking issues whe=
n
> > > > blacklist support configured, but without CONFIG_ASYMMETRIC_KEY_TYP=
E
> > > > configured.
> > > >=20
> > > >  certs/blacklist.c             | 83 ++++++++++++++++++++++++-------=
----
> > > >  include/keys/system_keyring.h | 12 +++++
> > > >  2 files changed, 70 insertions(+), 25 deletions(-)
> > > >=20
> > > > diff --git a/certs/blacklist.c b/certs/blacklist.c
> > > > index fa561c12eabf..9158bd9f9fc9 100644
> > > > --- a/certs/blacklist.c
> > > > +++ b/certs/blacklist.c
> > > > @@ -32,6 +32,7 @@
> > > >=20
> > > >  static const char tbs_prefix[] =3D "tbs";
> > > >  static const char bin_prefix[] =3D "bin";
> > > > +static const char skid_prefix[] =3D "skid";
> > > >=20
> > > >  static struct key *blacklist_keyring;
> > > >=20
> > >=20
> > > Hi Mimi,
> > >=20
> > > the script certs/check-blacklist-hashes.awk needs to be updated to al=
low "skid:"
> > > hash type too, otherwise build fails with "unknown prefix":
> > >=20
> > > $ echo '"skid:3afbecd5ee1d3d787c61270797e5c85065d030cc"' > certs/blac=
klist.txt
> > > $ scripts/config --set-str SYSTEM_BLACKLIST_HASH_LIST certs/blacklist=
.txt
> > > $ make certs/
> > >   DESCEND objtool
> > >   GEN     certs/blacklist_hash_list
> > > Unknown prefix (item 1): skid:3afbecd5ee1d3d787c61270797e5c85065d030c=
c
> > > make[3]: *** [certs/Makefile:21: certs/blacklist_hash_list] Error 1
> > > make[2]: *** [scripts/Makefile.build:572: certs] Error 2
> > > make[1]: *** [/home/brdeoliv/git/linux/Makefile:2244: .] Error 2
> > > make: *** [Makefile:248: __sub-make] Error 2
> > >=20
> > > It seems to be just a single line of code and the file documentation:
> > >=20
> > > -       if (!match(part1[1], "^(tbs|bin):(.*)$", part2)) {
> > > +       if (!match(part1[1], "^(tbs|bin|skid):(.*)$", part2)) {
> > >=20
> > > At the same time, I noticed you also dropped the Kconfig documentatio=
n change
> > > for CONFIG_SYSTEM_BLACKLIST_HASH_LIST when you fixed Sashiko's report=
.
> >=20
> > Based on Sashiko's comment, either drop the documentation change making=
 the code
> > self consistent or, as you suggested, update the script to fully suppor=
t "skid:"
> > rules like "tbs:" and "bin:".
> >=20
> > Either way is acceptable, at least to me.
> >=20
>=20
> Ok, I see your point: SKID it not really a hash to be added through
> BLACKLIST_HASH_LIST like full X.509 is also not supported here. So I'm fi=
ne
> ack'ing it as-is.
>=20
> However, to maintain the ability to add entries to blacklist at build tim=
e like
> we have for binaries, TBS and X.509 (with CONFIG_SYSTEM_REVOCATION_KEYS) =
it
> would be good to have a config option for adding SKID in the same format =
we have
> for hash, not requiring the actual certificate in, e.g., the revocation k=
eys PEM
> file.

Thanks for the review and Acked-by, Bruno. I'll keep this series focused on
runtime "skid:" entries and leave build-time SKID configuration for a futur=
e
follow-up if needed.

thanks,

Mimi
