Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921045;
	b=Z5VGKR0NBwTLQRXwCC4XZlb0sYmycO/qLh1/uGV060pW3OnSvHJg7FlaxnwTa9/LiSLw
	 izLxm/nExXKbEPoeY6jNWA4NgA0TOHEwGqSgXmgOf3Z7mX7xsrkovGmAJLmJd2/8Ipq29
	 B/RcII7R0krU7JR3h7PC4jr/Wu0JcCHATEpZneT32DKtg9GcNsX9tfWsNpDBwbzWPgIT5
	 /EuITRn2QsfDPz152lkLsnptVb4A6Ujzr3dKNTqTbfQOwdEtOzf+Do4r7fhRlbZnSSeIp
	 vhCe1gsnaH+/N9rd68dioeKWIKAjQRilL2HeTBHa6AacYzEogV7jewm8ei3LdmAg/Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921045;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Message-ID:Date:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version;
	bh=kVn8t4HP2C/Z4/LMAXdXh0h926APw0xnfGAmtcqSX2g=;
	b=pjJa2d3cngwbP6I7opfrvVRFClCoM7jxM8piiNbmS0GK1QmBJN1RCKyEm+563Tv8SI/a
	 tUwNvAT8nALDfsGY7bFpJ1Ye16utRxB7ypBUL+Fp+UI2lzz3wAbfQwqDEAuHrpI/vXiAp
	 hIyMU5SyJ0vCyHqTfg77OqIVZQM3SDf4EoXq/MO/SoLP14uylQ47ODy2xRZNNa87GcGTF
	 8is/Sbv937prwYqY7tk7P8YiEy1dpm49YcAJ9C/dY/pKtxIFpHcvvw4c91jNjvqTnfBGO
	 oKshf2smEfebdGHqLX6dAaUp+lXeXz4ztm1cmtPu51DNHfmSSKXEyuuAEnulJMzNddw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=AbwoMahi;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EADA0606A32F
	for <keyrings@vger.kernel.org>; Thu, 10 Dec 2026 16:44:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EADA0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=AbwoMahi
Received: from pps.filterd (m0528008.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAFth6s1111606
	for <keyrings@vger.kernel.org>; Thu, 10 Dec 2026 08:44:04 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=kVn8t4HP2C/Z4/LMAXdXh0h926APw0xnfGAmt
	cqSX2g=; b=AbwoMahizM8pYkS1B3LzGIwa6tNCZri0dGazR6F7I7AnTbtk+Y+OF
	F+THCsYBXlKAgMaGx2TLhClq76u1KssQOcv4XxyoOxiJxeCZwIzfkgQDWkmgQrpK
	8hWevkQpM7T/NOEy+YefXPoCIYTC6owGzogopBxUtZrZXHhtyS1Dn5exLGd8IjDp
	L9YR0bEqn6xUSDjXqXbmdS28dPXM8X387RwkQLpTu9A/x45gLsWth3FeHHyesbxC
	r7P+D8eRLNumcozqLXqa14r+VgYI/kDjdjj/ghEEUSi8D05HX5Q2FnjlEqNtif2G
	c01nBbXNczTKuPw+BnjseCmGVSLl0i3mg==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jfy568euu-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <keyrings@vger.kernel.org>; Thu, 10 Dec 2026 08:44:04 -0800 (PST)
Received: from twshared51487.51.prn1.facebook.com (2620:10d:c085:208::7cb7) by
 mail.thefacebook.com (2620:10d:c08b:78::c78f) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Thu, 10 Dec 2026 16:44:03 +0000
X-ThriftRelayHost: devvm45918.cco0.facebook.com
Received: by devvm45918.cco0.facebook.com (Postfix, from userid 235578)
	id F3C8E31511105; Thu, 10 Dec 2026 08:44:00 -0800 (PST)
From: James Burton <jamesburton@meta.com>
To: <dhowells@redhat.com>, <jarkko@kernel.org>
CC: <keyrings@vger.kernel.org>, <linux-security-module@vger.kernel.org>,
        <sashiko-bot@kernel.org>
Subject: Re: [PATCH v2 1/2] keys: Check keyring restrictions for request links
In-Reply-To: <sashiko-outbox-261571@kernel.org>
References: <20261210155852.2962043-1-jamesburton@meta.com> <20261210155852.2962043-2-jamesburton@meta.com> <sashiko-outbox-261571@kernel.org>
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Message-ID: <20261210164400.F3C8E31511105@devvm45918.cco0.facebook.com>
Date: Thu, 10 Dec 2026 08:44:00 -0800
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2NiBTYWx0ZWRfX2hNuzBuMWQEP
 YfXriwoA0kSI0L0I/7c/zGPH8gkE9uRf8EEnhCd6YIK+qEKW+dZtzvS/IMFXMARor4wChpu91+v
 PwIGb0rd6bcsc9ToMN3ia1bBanMJVrnykifdNDxG+FeWAi77lj/s6SUBgEURl1+5w2e5mJVzu4S
 NDFXGe+AI1RX/0i+zowOkz/LVsnjUQ4j0Ti9cLtNFRgOPMkxPIsUD+mZNvCAYkWDALOuEY18SRd
 gItyUX9VYnL2jUDKc2wNdnVKc3iyUTCA3eOFxd92Ux06txGMNmkICib5fdtKRyeHlOupAwaT/Uz
 ivnlqlPuI1jEMTc/vq4ijaVHrizCropziJSX5kS5wPI6U27TkhoXpxblukJcWUmRQutvwcQTLnM
 vRFuBf3gwrCIaseVYLdCOpbma/gP41aA80Bh5M9Vu3jyPJA/NUbp2L/dAfDsSlSIXfGuSC7rhyr
 PTI+xVnbz+/yaYPDdvA==
X-Proofpoint-ORIG-GUID: ZbYK3bIN_RJ97V-2j4yovsBrGM3NsnEL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2NiBTYWx0ZWRfX1/pvnMR975a8
 tv/EdW8L944Qg9VX3ejKp1CWgF/UxLWG+x5Z2ffjMLUimUnSXtbws4PGnQcxXWXW6AkXtOJDgNZ
 UOgZW4t9nLdfpTHRFiJNfxnwRgdysVM=
X-Proofpoint-GUID: ZbYK3bIN_RJ97V-2j4yovsBrGM3NsnEL
X-Authority-Analysis: v=2.4 cv=HMFWhYtv c=1 sm=1 tr=0 ts=6b1ad6d4 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=7x6HtfJdh03M6CCDgxCd:22 a=_1IyUuN4QrATX339ibzo:22 a=b-_4pLrCKdM1zEIlSvYA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01

All five points stand; I withdraw v2.

The first is decisive: an upcall that instantiates with ringid 0 relies
on the construction pre-link, which v2 removed for restricted
destinations. My guest handler instantiated with
KEY_SPEC_REQUESTOR_KEYRING and never hit that case. The
uninterruptible wait is wrong on a syscall path and the helper deadlock
follows; the -EINPROGRESS sentinel collides through
keyctl_reject_key(); the unlocked restrict_link read races
keyring_restrict(); and skipping the pre-link costs request coalescing
for restricted rings.

The finding stands: a requester with Write on a deny-all restricted
keyring and on the protected key's serial can, through a failed upcall,
replace the protected link with a negative key, because
construct_alloc_key() publishes the construction target without
applying the ring's restriction. The reproducer went with v1 and v2.

Which shape do you want in v3?

(a) Refuse construction into a restricted destination:
    construct_alloc_key() returns -EPERM when
    dest_keyring->restrict_link is set and the key must be built.
    Callers wanting it in a restricted ring request it with no
    destination and link it afterwards with key_link(), which checks
    the instantiated payload. Smallest change; unrestricted rings keep
    the pre-link and coalescing.

(b) Keep the pre-link and make construction honour the restriction:
    record the restricted destination in the authorisation record so
    instantiation, including with ringid 0, applies the restriction
    before the key becomes positive, and have failed-upcall negation
    unlink the target from a restricted destination. Keeps requester
    semantics; more code.

I lean to (a): a restriction callback needs a payload and a
construction target has none yet. I will implement your choice, with
the reproducer as regression test.

James Burton

