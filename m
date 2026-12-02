Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796249918;
	b=uiPXoV5hpSxawHObEXjruhxKBFreNdwpBd6rv6tJfrULSOCk9D2nDTyscc3r5MBOr6NI
	 dYuLfUeUe7sFrnIsGRK0ApFYDAO3ZCUD4Cj03Lkf4LvMWGb87DkHp/CtXCZt28Ck7aoMN
	 MIJCpx/BWrltyhQ1idyeNHCqfbqhDkcn4DZOR5nHdU+3aZdP/4dDW+IPHxCR62VhUXgpL
	 ivdTXbc3C1H3XlvqgerILV0n60EDD4hE4aiMjW+0VVFd+xrhug/4b/qSqs1adX3COjf5h
	 UxQb7lxO/F5mX6oukSkLTeQSQb6yTu2TuIwto078HEPAIjgh61W36VPsqGmQyAxNCaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796249918;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-TM-AS-GCONF:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Uwz9otmNFxxV6w7gsbizHDyv6cPLzL/dmF3IObW3yXc=;
	b=Z2FJEqNH6EPqPqFvGtBBfeRc7htlu5EQtHPm8ryPrw1y4icl9Pu03Sv2eLJa88GvEp6C
	 CWL7dp0ja/I5KMrQSlZq77njjNuMDEEPM1i6BrJ7dfYiXyDax73NmK+ku7vKgvvODXxiK
	 Vcf1ecJsEZMEtl0LjmnpPARPQBYEMxXBEGn3pN+9SjTLlmenU6JNIJP+Xr8ukXNT0W8Bl
	 N2FyLrQE03BBN5RkGInfC9Z6GmcEuznmoTwCppCePh4/D1d7rz1f90fwvwEa5ftvW8m2G
	 OvJq9uR45AQtS9/8GkHTjmWvKFkVgfyxxwhtM86Yir6X4jgnCqOm+SfWrZiyrBhBzcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=LvmfaAel;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 183AC606A330;
	Wed,  2 Dec 2026 22:18:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 183AC606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=LvmfaAel
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2LZG0W1582921;
	Wed, 2 Dec 2026 22:18:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=Uwz9ot
	mNFxxV6w7gsbizHDyv6cPLzL/dmF3IObW3yXc=; b=LvmfaAelbn3o2SmA8kxm9u
	7Fgqqxr+2LtpLCx4iaqn2iJbqmr0tOWMCGv6kHpxNaaDc01ALb+e7QXM/x674/wv
	iB+Lw2BoL9NBQOxJOKnpU1tMWq9bJAWGPa/1o3T/iayOORTlDFtA7S1fCyJgevRG
	FYw+kZCYQIJVq8MyU0UY72/RGDtAaJ/hCOg4BR8qFW6eoXOnUtCIOPSI4rm6uzkJ
	Nud6nuO2qvDh326jzisj1shyZyk9n2V53JhAYwxX1IsuR5PpAOtfBIKO6W38zoEA
	8jBBy5uRnHsMkg84sUoLGgao5aBIV37j9hEo4wMoLOj5+SFpq/kN43ztclohadrA
	==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jan7ustx0-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 22:18:19 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2LJPxN2590671;
	Wed, 2 Dec 2026 22:18:19 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4ja0pq5vyp-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 22:18:19 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B2MIIfe13042004
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 2 Dec 2026 22:18:18 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id EBB135805A;
	Wed,  2 Dec 2026 22:18:17 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7A3A25805F;
	Wed,  2 Dec 2026 22:18:17 +0000 (GMT)
Received: from li-43857255-d5e6-4659-90f1-fc5cee4750ad.ibm.com (unknown [9.77.162.217])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  2 Dec 2026 22:18:17 +0000 (GMT)
Message-ID: <130326f3dc0cdccadb8577d411b0cd5645c70115.camel@linux.ibm.com>
Subject: Re: [PATCH 1/3] certs: blacklist: define skid: entries and add
 is_key_blacklisted()
From: Mimi Zohar <zohar@linux.ibm.com>
To: Bruno Meneguele <bmeneg@redhat.com>, linux-integrity@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>, David Howells
 <dhowells@redhat.com>,
        Roberto Sassu <roberto.sassu@huawei.com>,
        =?ISO-8859-1?Q?Micka=EBl_Sala=FCn?= <mic@digikod.net>,
        keyrings@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <DN66LCLCYBP5.O2KSAOOS8SYO@redhat.com>
References: <20261106173149.707244-1-zohar@linux.ibm.com>
	 <20261106173149.707244-2-zohar@linux.ibm.com>
	 <DN66LCLCYBP5.O2KSAOOS8SYO@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 17:18:17 -0500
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
X-Authority-Analysis: v=2.4 cv=Vvy2kO2n c=1 sm=1 tr=0 ts=6b10992b cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8
 a=bDusTIR8Lvus6cAnHCwA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: HOEaQ11yBlrse4GWbc--MEQiWay0anKe
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA4OCBTYWx0ZWRfXz3chUYvSYgLu
 rmrgKnNjetdxggeB1Q09VLACgZmGvBtyJG0TWw/LaHyCVifMzb5yEzy+PtEcL+6eQ5ORzyiEr+N
 nq/WAbbF/TGSo6GOBb4JOR8S6JTUEMk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA4OCBTYWx0ZWRfX7B69A4AHVPnW
 uXORIgv4xJoBB9JPt9H2qOGGCNLhXHrj5BggbVTjXzPwSBzMEUnueMD+N4dfft7ZgPhCt07qMwy
 q55Yf+oER/gnuK8hdIlfEz4Ub4wx/D9T3Cc9/lEPEZuVTuFBXQ4oRi0ulmUvok3qWed7s2JmNAu
 bsWNxYbG9w9cYLd34aHjO3hAtcebiUaFC6gIEXZcL7HXRNjBXjc2IcQvSX4Ny4aa6TwwNvYJr9J
 wvKwubFCL84TCwH+fInyxBMM9nJkIoPz9cbizvktXS73F4Rfv1gdNGwg7vqPg9qUQTWo7Kdyo2+
 UXnV6DlEX3ng+j89TBIjTolJ2n5AI/YB/oQLzhdAeA2mnoSIcB8MDMHB+ZKfSf3rxDibJkCNd3u
 rUUos9is0WoSjD8sC/G3lNyLdv/ZDWCSLUQNTl2u7fggkJ82uVZNdTLnowrZnowKhe7UsTpN5Uk
 tqFM4Vtj1jqebSWJGww==
X-Proofpoint-ORIG-GUID: HOEaQ11yBlrse4GWbc--MEQiWay0anKe
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_06,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 phishscore=0 clxscore=1015 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020088

On Fri, 2026-11-27 at 14:49 -0300, Bruno Meneguele wrote:
> On Fri Nov 6, 2026 at 2:31 PM -03, Mimi Zohar wrote:
> > A "tbs:" blacklist entry is only compared against certificates being
> > added to a keyring or presented in a signature chain, so it does not
> > stop a key that is already loaded from being used as a trust anchor.
> >=20
> > Define a new "skid:<hex>" blacklist entry, holding a Subject Key
> > Identifier, and add is_key_blacklisted(), which looks up the SKID of an
> > asymmetric key in the system blacklist.  Entries are added like "tbs:"
> > and "bin:" entries and are subject to CONFIG_SYSTEM_BLACKLIST_AUTH_UPDA=
TE.
> >=20
> > blacklist_vet_description() now uses a prefix table, since the prefixes
> > no longer all have the same length.  "tbs:" and "bin:" entries behave
> > as before.
> >=20
> > For example, to add an entry for a certificate (the signed string must
> > not include a trailing newline):
> >=20
> >   skid=3D$(openssl x509 -in cert.pem -noout -ext subjectKeyIdentifier |
> >          sed -n '2s/[ :]//gp' | tr A-F a-f)
> >   printf 'skid:%s' "$skid" > skid.txt
> >   openssl smime -sign -binary -noattr -in skid.txt -signer signer.crt \
> >           -inkey signer.key -outform DER -out skid.p7s
> >   keyctl padd blacklist "skid:$skid" %:.blacklist < skid.p7s
> >=20
> > The SKID is also the hex string in the description of the key on a
> > keyring, and its last four bytes are the key ID in the security.ima
> > xattr, so an entry is easy to correlate with the key it revokes:
> >=20
> >   # keyctl show %:.ima | grep 073d
> >   927946571 --als--v  0  0   \_ asymmetric: test signing key: b7809c337=
2a07fe87248dcec7ff047a40fb3073d
> >   # keyctl show %:.blacklist | grep skid
> >   1014808518 ----s--v 0  0   \_ blacklist: skid:b7809c3372a07fe87248dce=
c7ff047a40fb3073d
> >=20
> > Signed-off-by: Mimi Zohar <zohar@linux.ibm.com>
> > ---
> > Changelog v1:
> > - Addressed Sashiko issues: drop Kconfig change, linking issues when
> > blacklist support configured, but without CONFIG_ASYMMETRIC_KEY_TYPE
> > configured.
> >=20
> >  certs/blacklist.c             | 83 ++++++++++++++++++++++++-----------
> >  include/keys/system_keyring.h | 12 +++++
> >  2 files changed, 70 insertions(+), 25 deletions(-)
> >=20
> > diff --git a/certs/blacklist.c b/certs/blacklist.c
> > index fa561c12eabf..9158bd9f9fc9 100644
> > --- a/certs/blacklist.c
> > +++ b/certs/blacklist.c
> > @@ -32,6 +32,7 @@
> >=20
> >  static const char tbs_prefix[] =3D "tbs";
> >  static const char bin_prefix[] =3D "bin";
> > +static const char skid_prefix[] =3D "skid";
> >=20
> >  static struct key *blacklist_keyring;
> >=20
>=20
> Hi Mimi,
>=20
> the script certs/check-blacklist-hashes.awk needs to be updated to allow =
"skid:"
> hash type too, otherwise build fails with "unknown prefix":
>=20
> $ echo '"skid:3afbecd5ee1d3d787c61270797e5c85065d030cc"' > certs/blacklis=
t.txt
> $ scripts/config --set-str SYSTEM_BLACKLIST_HASH_LIST certs/blacklist.txt
> $ make certs/
>   DESCEND objtool
>   GEN     certs/blacklist_hash_list
> Unknown prefix (item 1): skid:3afbecd5ee1d3d787c61270797e5c85065d030cc
> make[3]: *** [certs/Makefile:21: certs/blacklist_hash_list] Error 1
> make[2]: *** [scripts/Makefile.build:572: certs] Error 2
> make[1]: *** [/home/brdeoliv/git/linux/Makefile:2244: .] Error 2
> make: *** [Makefile:248: __sub-make] Error 2
>=20
> It seems to be just a single line of code and the file documentation:
>=20
> -       if (!match(part1[1], "^(tbs|bin):(.*)$", part2)) {
> +       if (!match(part1[1], "^(tbs|bin|skid):(.*)$", part2)) {
>=20
> At the same time, I noticed you also dropped the Kconfig documentation ch=
ange
> for CONFIG_SYSTEM_BLACKLIST_HASH_LIST when you fixed Sashiko's report.

Based on Sashiko's comment, either drop the documentation change making the=
 code
self consistent or, as you suggested, update the script to fully support "s=
kid:"
rules like "tbs:" and "bin:".

Either way is acceptable, at least to me.

Mimi
