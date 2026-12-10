Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796866259;
	b=l2MwSrzBDvh2dYxwJtDpNuQRP2EmQk62CNrPslYe6NgeeDit7pvwGLrEL37f+9Y3FoRH
	 okL+Jd4n/6Ow2p26zJSRBksBSRAZQv80qo7h/mSoM7XWeBaBiMw7Yde4YmYJQKxZ1xTD2
	 YqaNGMsrRccdl/G0w2cZmr0sW6+hLh//26hKvMuMoEcAy75N5l4ZojLYohXSnsucjjVhW
	 RWE7PonOP/7KE2AYGzNzYYPWgxMpPH40cZljgNg2HHheELJ5oaQbkZvdM6/KDw2VkWAC6
	 nb5ucgOIe3p3mMKHuTw1zDIS6CaS33Jta/bjlFlkRlwXS+Dkmel5GTlUlxsS06fqJgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796866259;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version;
	bh=hB1u5WMVDPlsLToOChmx9Id1h4AJh9bH6u8kqfNLesY=;
	b=SttIXXwW+pL2+ANTGb1eEFkSuVzwP91nrotBtY1NmUxXjUh/dMqxZ403DULBTtDdHXlP
	 xJ0lfqoqu6nab/6s4e+NU1/xXuAG46kK321rjj9IgMFx+57uWXaFypHHx4Hpe9S9mY0dT
	 32NjYOh7JNBEhcQt3OhFgsAD7mgbrINQSNxdLF4CD6WF/SAblsVKceeZptWf25X/2fY7C
	 chG38THE4mbgtFc9qC3Z16R8jvcXa5gclDq/LkK5mRxAqVzqP+BDh2aw0AuqvyCblWW7I
	 8XXdJSOZucquvyPF5KhexNIfWyNU/cHwsyKtRSHn94h1IHb/nJ+Avnsdf33DrLppmkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=YsMpQ4IW;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CDFD606A329
	for <keyrings@vger.kernel.org>; Thu, 10 Dec 2026 01:30:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CDFD606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=YsMpQ4IW
Received: from pps.filterd (m0528008.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9J1Jln2745113
	for <keyrings@vger.kernel.org>; Wed, 9 Dec 2026 17:30:57 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=hB1u5WMVDPlsLToOChmx9Id1h4AJh9bH6u8kq
	fNLesY=; b=YsMpQ4IWJkD6Zl6RWS6vtHFvrJVIX1OkgxWc1k5+Do8rnhlbcNpxp
	iuqQGzPXtIUe2QkjvWfS9rDejLwcow1RO2VtunvnLG75IpYuweXrRjCp23buwDhT
	yTuFTEjhWMNbSllAjFVFYEutlFMcVlK/wp4rXylc7E4oouQVhN+vof+Jhl3FWeW+
	nY4LxldBaWhCSg3H4yleL3KN+k7tmYYlgJSDV6QpQduM54/H4X0PyXFwW1qXr6x+
	jDcKTXlDRn3SH0PEGTyhUoopnw9J3zzMxOQSey6vny6AsDvLBp27axXPrSRWR7nU
	f7SYwlsJKNNGh0odKfOm7lzI5pH3X5Ysw==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jeu4311up-2
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <keyrings@vger.kernel.org>; Wed, 09 Dec 2026 17:30:57 -0800 (PST)
Received: from twshared53479.51.prn1.facebook.com (2620:10d:c0a8:1b::30) by
 mail.thefacebook.com (2620:10d:c0a9:6f::237c) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Thu, 10 Dec 2026 01:30:55 +0000
X-ThriftRelayHost: devvm45918.cco0.facebook.com
Received: by devvm45918.cco0.facebook.com (Postfix, from userid 235578)
	id 72B343122994D; Wed,  9 Dec 2026 17:30:54 -0800 (PST)
From: James Burton <jamesburton@meta.com>
To: <dhowells@redhat.com>, <jarkko@kernel.org>
CC: <keyrings@vger.kernel.org>, <linux-security-module@vger.kernel.org>
Subject: [PATCH 2/2] keys: Preserve user key expiry across updates
Date: Wed, 9 Dec 2026 17:30:46 -0800
Message-ID: <20261210013046.3454551-3-jamesburton@meta.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261210013046.3454551-1-jamesburton@meta.com>
References: <20261210013046.3454551-1-jamesburton@meta.com>
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAwNSBTYWx0ZWRfX5A+wdR5PEJLe
 5bxRTQ6Iws3Gx0ZguJZ1RkQhVs1CABEVmzUM5jKOXRn0NJ/X7EbZnbX+/ABcOHEFBNwMX9yrdSu
 oFmSzgEC6ikO1cYAIrovvX3KkEj4TSlR6dNkNiBhyqFcKfoEPu5ERyFoQ5EcyeleLhCsppjRw3d
 xuRZrTddm65/9c2u4ZuDTclRsvYyFVhXvT5F+0vRUY0FA+xxUx8yWE17yWKdPQPDuggBhkdqd52
 gQ7KKMLwyV1pY9YWRvrJCdRkMRBMEOdDb+7kaHOjUZ7wkgZrJTvUPIMj0vlszyHBNZm+5NULowS
 HJdo/sahxjc5YB/kHtLnaL6qjb+D/I76mTVZvKj4LVFkm1YE9QtXgrmgmL75tw992rKGDmwJhKT
 pxcReJgfadaBGeNlcYSGFC2Wp9cgi7muiewlLgUzjpY3cz4FM/HQKW6O6E5nqmNo1eGsSHsbpt6
 m5bwVLR9+xVp8Mm6+4g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAwNSBTYWx0ZWRfX63/5P5PXNmiT
 WuhYv8F35E3OYSrnS/bwV0vOI0gjUtPTmO110jnLCEm17j3siNCxjbZMoKcA0vkWaP1emi6Vmg8
 TL5nrSpPGrmhnr0we8aePGetLjCLIXk=
X-Authority-Analysis: v=2.4 cv=Ta4DJhQh c=1 sm=1 tr=0 ts=6b1a00d1 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=_1IyUuN4QrATX339ibzo:22 a=VabnemYjAAAA:8 a=PbL_TS4EBngy6JHT-a0A:9
 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-ORIG-GUID: 1txg5XGbAa6D1ohfxNdlz_os5-YnI-I0
X-Proofpoint-GUID: 1txg5XGbAa6D1ohfxNdlz_os5-YnI-I0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01

KEYCTL_UPDATE initializes the preparsed expiry to TIME64_MAX.
user_update() applies that value along with the replacement payload, so a=
n
update of a finite user or logon key also makes the key permanent.  Conte=
nt
Write and Setattr are separate permissions.

Reproducing this with a finite user key showed that a write-only delegate
was denied KEYCTL_SET_TIMEOUT but made the expiry permanent with
KEYCTL_UPDATE.  Preserve a positive key's current expiry unless its
preparse method supplied a finite replacement.  Keep the existing behavio=
r
for updates that positively instantiate negative keys.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: James Burton <jamesburton@meta.com>
---
 security/keys/user_defined.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/security/keys/user_defined.c b/security/keys/user_defined.c
index 6f88b507f927..eb7cfdc99aac 100644
--- a/security/keys/user_defined.c
+++ b/security/keys/user_defined.c
@@ -108,8 +108,12 @@ int user_update(struct key *key, struct key_preparse=
d_payload *prep)
 	if (ret < 0)
 		return ret;
=20
-	/* attach the new data, displacing the old */
-	key->expiry =3D prep->expiry;
+	/*
+	 * Attach the new data, displacing the old.  Preserve a positive key's
+	 * expiry unless preparse supplied one.
+	 */
+	if (!key_is_positive(key) || prep->expiry !=3D TIME64_MAX)
+		key->expiry =3D prep->expiry;
 	if (key_is_positive(key))
 		zap =3D dereference_key_locked(key);
 	rcu_assign_keypointer(key, prep->payload.data[0]);
--=20
2.53.1-Meta


