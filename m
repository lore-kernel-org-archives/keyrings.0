Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921078;
	b=iImaIhMqVnCBnQsHzwJVePwlcHvajWp9u+hr6R9yHJfxj7AVZ3znXAMpb7QCt/gNgZMv
	 uCrovWh6ikt7xOPCQR2zK0hziR04m5OOq/+FWlazPurjR4J2RYPhIQzh/yCvm4Viz3yPH
	 DAPXydsuQx08Ux3p80RR8TqIrbPUvHvDngMDzneb3QERlkV+vyQnfqbxGRhoZHpL6m4Bl
	 2cbExFMtIxHRtAELj5dvjiWyKzOmSbYJpoUr2VacNAtSdQXBDVyauipgH7yRiBXr493rN
	 gwTdeugR5T3mfkQrOf7mAERHfGqOx46rfyU0FhhYE0WkFSxdrdtyDEzEpHuUCMudbAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921078;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Message-ID:Date:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version;
	bh=pCcUISbE9ScnS+HeyjSA3H0uDjl8BpRWWIWrAJTciEw=;
	b=qlSJCxFPHgoxKchMx3DwJIwNCNaFKuaxaOG0L8X741krdG0szkf4fuwfgwfGNek4ztB8
	 YIqjnHB2h4CfgaTjI1SJjkNtON1435L+GdjFKsYOqjLIK+qzQRwUd3jPStC5y2aI5nW2R
	 zMFs9ILN3Wp8vzpSAoyi7+J/ubMKayLBo0wEzB90XeNdH+jL6Sv3kKe/CZwSunPGwN5YQ
	 HL+zyDMTgQs546e87ybjmBfJmYScxIYzhpiFSZRarbEgovhMXpsafdLBQzn/vXfKMGgJu
	 X0PMgk7wAvvgc8ou8Szlk1ddFDUdVd4Xuxx/ic18SAuwbs52bJhoWENl0RiJov10z1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b="Wq/BqPq1";
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4E87606A325
	for <keyrings@vger.kernel.org>; Thu, 10 Dec 2026 16:44:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4E87606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=Wq/BqPq1
Received: from pps.filterd (m0148461.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA46oSP274521
	for <keyrings@vger.kernel.org>; Thu, 10 Dec 2026 08:44:37 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=pCcUISbE9ScnS+HeyjSA3H0uDjl8BpRWWIWrA
	JTciEw=; b=Wq/BqPq10Tw8hSrAOcjOgc/koM5uddMDfAVcPKCq37NSOVTSOHgkN
	5iIHd+kH1tdnGKGOFZ5AJxyNflyJG68GaMLL2FMWv/vdebS5wisCRJRordtbCcaV
	7WYzU6h7W5n6kvJIk2JWSimxNQ/Qjti6Ez4hdisTVnMW0VSyoBWEB/HAKvPM/o3l
	kxkNJskPyawcr80YUh3llyQcDMABpwHorwxGkj7GWznLdVOyUs6Hdo0QME+XLckD
	LsTAxdi7bXE4SwARTA7kAFP4Zqxl+fRn8zqbEc4xkfuM7MTNiASESOtRHG9Ftj13
	s1kQiugbG6rJ+TXT+zPrZ7q0wJtzq51LQ==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jfjs8v908-2
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <keyrings@vger.kernel.org>; Thu, 10 Dec 2026 08:44:37 -0800 (PST)
Received: from twshared109544.02.prn6.facebook.com (2620:10d:c0a8:1b::8e35) by
 mail.thefacebook.com (2620:10d:c0a9:6f::237c) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Thu, 10 Dec 2026 16:44:36 +0000
X-ThriftRelayHost: devvm45918.cco0.facebook.com
Received: by devvm45918.cco0.facebook.com (Postfix, from userid 235578)
	id EB2A9315117A0; Thu, 10 Dec 2026 08:44:33 -0800 (PST)
From: James Burton <jamesburton@meta.com>
To: Herbert Xu <herbert@gondor.apana.org.au>, <davem@davemloft.net>
CC: <dhowells@redhat.com>, <jarkko@kernel.org>, <linux-crypto@vger.kernel.org>,
        <keyrings@vger.kernel.org>, <sashiko-bot@kernel.org>
Subject: Re: [PATCH v2 1/1] crypto: af_alg: Require Read permission for keys used by hashes
In-Reply-To: <sashiko-outbox-261588@kernel.org>
References: <20261210160103.2981813-1-jamesburton@meta.com> <20261210160103.2981813-2-jamesburton@meta.com> <sashiko-outbox-261588@kernel.org>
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
Message-ID: <20261210164433.EB2A9315117A0@devvm45918.cco0.facebook.com>
Date: Thu, 10 Dec 2026 08:44:33 -0800
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2NiBTYWx0ZWRfX5wtXR9P0pKez
 rG2usv1EoosG8RCK+9B9nvzybwAa/J7G+AmIZQBk2it6yOSHHZAP61eRPk188jQPQTd5C0vUK4j
 F/JglL3I1hdrpiA+yxL1cNGDv6Sp2XY=
X-Proofpoint-ORIG-GUID: 1fUn4iz3GzAavKvwKpla6fkNFY9aL1jW
X-Proofpoint-GUID: 1fUn4iz3GzAavKvwKpla6fkNFY9aL1jW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2NiBTYWx0ZWRfX5kpJ2D0ZZ5Je
 TDFeA9UDvbuFWMvEVbXwgEB7H7SFUhnpTik8wAmXJQ3ujMo2/iVoBl+VmIbY6TMKm691ES7GEPV
 cC1SRpnOdDjrRNgNXsjE8aVqCxRcPRiE1oR4h9uvKkcTQJbp+NA27GbOKOlIGUW5rp123kSykTq
 JiNccS8OagPzeD8cInq+m+cAFhKnl9tApvuD638gAfeiqmOvHN9kehSJPb3J2VaW3OE0w7fKICc
 HNRS8ogLbaw7HfwUih1+dHj5AhnlnBKLTxgoo9q1mx4eApplFgurVyIA7Z+xDSOy+SN9iqWhERV
 b+icAy/WZuFBqjQRvIWFCjVDNQg76b4c2Sn8uIk9PDVRxlU5pT8YOBwc3L0Z7Z/K3R1/gwDA1Sk
 wU7QvYuEgt2HImVF3E1d3pFrl98rC0JePSmV0TFwtVF3VjVIUihkj2qZ++UUK1oYnXRu0URyEl7
 g3H3VyanS/7SkVF04zA==
X-Authority-Analysis: v=2.4 cv=K+a3jCWI c=1 sm=1 tr=0 ts=6b1ad6f5 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=7x6HtfJdh03M6CCDgxCd:22 a=03ozwUkBphtHgyqjj1sw:22 a=3iHJLWdmX5OzD6bzay8A:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01

Agreed. Requiring Read and user keys on every hash socket breaks the
documented use of ALG_SET_KEY_BY_KEY_SERIAL for MACs with logon,
encrypted and trusted keys. A logon key is meant to be usable without
being readable, so hmac() with an unreadable key is intended
behaviour, not a leak. I withdraw the v2 hash-socket rule.

What remains is narrower: keying an invertible keyed hash from a key
the caller cannot read returns the key. On 6.12 stable that is ghash
(and polyval); I first saw it on a Debian 13 kernel. On current
mainline those are gone, and the seed-keyed checksums (crc32, crc32c,
xxhash64, all CRYPTO_ALG_OPTIONAL_KEY) are already outside the default
hash allowlist, leaving only af_alg_restrict=3D0 and AEAD templates that
wrap such a hash through crypto_grab_ahash(), as the review notes.

Proposed v3, for comment:

- keep KEY_NEED_SEARCH and all four key types for every socket type;
- in alg_setkey_by_key_serial(), for a hash socket whose caller does
  not also hold Read on the key, refuse algorithms whose output can
  reveal the key: anything with CRYPTO_ALG_OPTIONAL_KEY set, plus
  ghash/polyval by name (they carry no distinguishing flag);
- leave callers who hold Read untouched; they can read the key anyway;
- handle the AEAD wrapper case the same way on the aead socket, or
  leave it for a follow-up if you want this patch kept to the hash
  path.

If you prefer the check at the algorithm level (a flag for universal
hashes, or a hash_allowlist entry in stable), I will do that instead.
The stable backport is the case that matters.

James Burton

