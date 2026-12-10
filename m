Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918473;
	b=zd7abWTiRs1WZzvF6dr5fh6yJklN0TzAU1LSOteA/r4SO5++H9empaMv04xB2flFzq/D
	 QP5h1kj1DdivVOTt10nYMN8m7FDCayd0umfRST349HRUDpiOeUZYSjaNMEYzEEStoKAMs
	 6kauIZYaDkNph7djvkF0YTsvUJ4LL2uJOnXyy+wlVzGt7b1aO/Gcc1+ggYTooMpeS3G9N
	 NLC5LiXq94Oy+H28kKCBgep//vanBGz6VHronbjZV/GG3vUrIy9H0JINeUZSS84lqkwpw
	 p13RrvOfnCfcuNKPk8ioqKDnAcN1KRskUFUG54gea12SftU+aGwcrxheMZzXanwIxBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918473;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version;
	bh=CGVC2higGiW4X29sEjiGZD44kKvYP5cJ9WdBGGgKyNU=;
	b=dL6Nv+RaWLavtQRTGaIBweQm2Ve3saGMhiZgbtBrEzvstHu+TLOGsq2Yvlnk2DFlZaDi
	 8YLK07sqmoamKkRAf34q0GgWpzyHR5w0uCToBo4eYEwOYHpdUiFY7EFyndmGkQHFpGrVB
	 QwtQ+rVb9eOEf9Ea3aDUBWZ1anHBY4KRAhP/PZskLFanLdsaQN5bLq4Qa8bWwQimJTbga
	 2TcA2pCZIvhuSWasBFwKOox/O/Vx42+qF4IO9TfNFkTWovd8W/oO6Yh6q0oJtgClJzvQK
	 oTFfWSIu0BomeTbQW5QzfB/F0wr1VgEtMh+WrQATmS+U31Vy2DbVd7uAiisYP0YFJcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=CTe4vfTZ;
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0a-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD3CF606A32F
	for <keyrings@vger.kernel.org>; Thu, 10 Dec 2026 16:01:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD3CF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=CTe4vfTZ
Received: from pps.filterd (m0001303.ppops.net [127.0.0.1])
	by m0001303.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BA470Pr1029019
	for <keyrings@vger.kernel.org>; Thu, 10 Dec 2026 08:01:11 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=pps82601-s2048-2026-q3; bh=CGVC2higG
	iW4X29sEjiGZD44kKvYP5cJ9WdBGGgKyNU=; b=CTe4vfTZY4/nMrX8MIbpxmBcs
	r7/w+LTtALPYWcaXCh3AOo3K/8ZsPBbQyXsdjwc/2ooj2gGVmR/ARWMp+n4WQ8UX
	9XDRydwvDfo4qrg2WHzsPUVwHwCF11l64Ii6A02z9kt2y0tjctKqZl2Ou4fP7Ckw
	R+K+T2aSGfcxvZl7JlSkb0JAUNoHvEsdwBhFsO/Fvb78AuKa5hnl+W5FeKFmugGR
	p8FenzjlCbbjJAyyxbLw7BBV3bFjauOstZWJtgqtxu+9sZ+/2GEoyrc7wEB4Fq0Q
	7knuu8WHvOMrdX8aW+UuUZCP+pNDzHLKUnYvBLAI1TJNpKWhRwAvLEwwbr9+A==
Received: from mail.thefacebook.com ([163.114.134.16])
	by m0001303.ppops.net (PPS) with ESMTPS id 4jfm25kh2n-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <keyrings@vger.kernel.org>; Thu, 10 Dec 2026 08:01:06 -0800 (PST)
Received: from twshared3824.54.prn1.facebook.com (2620:10d:c085:208::7cb7) by
 mail.thefacebook.com (2620:10d:c08b:78::2ac9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Thu, 10 Dec 2026 16:01:05 +0000
X-ThriftRelayHost: devvm45918.cco0.facebook.com
Received: by devvm45918.cco0.facebook.com (Postfix, from userid 235578)
	id 468A3314EF387; Thu, 10 Dec 2026 08:01:05 -0800 (PST)
From: James Burton <jamesburton@meta.com>
To: Herbert Xu <herbert@gondor.apana.org.au>, <davem@davemloft.net>
CC: <dhowells@redhat.com>, <jarkko@kernel.org>, <linux-crypto@vger.kernel.org>,
        <keyrings@vger.kernel.org>
Subject: [PATCH v2 0/1] crypto: af_alg: Require Read permission for keys used by hashes
Date: Thu, 10 Dec 2026 08:01:02 -0800
Message-ID: <20261210160103.2981813-1-jamesburton@meta.com>
X-Mailer: git-send-email 2.53.1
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MyBTYWx0ZWRfXwXkCobY/SmPD
 b0YXM2RRCNg015Lfq5yuoH66o/g15JcUICvwgVJ1lSUxCQHAR+/k+cc1UwyvDMFxMD6N84GJZnp
 UXXpA7Xvp+Bmvmq5LPQD2NU00qPM85Nct8bOUggBEWzco4SwTyzJGDQN3R7XG5TsqNBGHm9MvyW
 9a+pIqlL6ZSuHTnXIV/urZTFmvX1ZS9HjeritHP1turb1IPpAqggGfzg33KlbbwmdmbrR2gZD3c
 Tfxloan9XGOOVV9nqt0k3vdu6RNFj3CIwFy33fT6R/Arg0HXyJ22J/Wimpn5TudkjmUw+4QLo4j
 4qeZXW5zGaXR9fuf+0DxmpqG7EaZS+mHDYTRj4EgQ5bVRDQq8UMUwuwybL85ITtJE1xTLcs0ZqM
 IirWibmqUPZOk7x1Q//hXnDLGOvbwg==
X-Authority-Analysis: v=2.4 cv=WN3qzXsR c=1 sm=1 tr=0 ts=6b1accc2 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=_78whYxrdx1mplLwxq1U:22 a=VabnemYjAAAA:8 a=J3pQfQ4N829BL6iw6hcA:9
 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-GUID: nq-bQuoMDgaZdeCLzgeHMvsZBTpkVQu8
X-Proofpoint-ORIG-GUID: nq-bQuoMDgaZdeCLzgeHMvsZBTpkVQu8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MyBTYWx0ZWRfX3L91QAVItLbn
 c3YJoicYa9GYLBZsvOaWOcRUxbt9NFTjZ9c1qssLKYm8xCBKAjJJ2CnlvsfWHmxNI+rvrw0WOT/
 Re72XwKacAN3Vy6OCu/kKxrZXQCGSqY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01

One fix in crypto/af_alg.c, found by code review against the current
tree and confirmed in QEMU guests on current mainline and on a 6.12
stable kernel (reproducer sent to the maintainers separately, not to the
lists). The keyrings maintainers are in copy because the permission
model is theirs. The patch follows as a reply.

AF_ALG KEY SERIAL HASH PATH USES SEARCH INSTEAD OF READ
Current mainline: b83b037f934ea2bca81cc159e11e6814bb435ac7,
present since 7984ceb134bf. At the default restriction level, an unprivil=
eged
user used hmac(sha512) with an unreadable logon key and another user's
search-only key. The output matched user-space HMAC under the known keys.=
 This
is a chosen-message oracle, not key disclosure.
Stable: A Debian 13 test of 6.12.118, which has ghash and no AF_ALG allow=
list,
returned each 16-byte key directly. The Search lookup and payload copy ar=
e
unchanged at the mainline commit.
Reproducer: available, sent separately to maintainers.
Conditions: The caller needs no capability. CONFIG_KEYS and
CONFIG_CRYPTO_USER_API_HASH must be enabled. Current mainline also requir=
es a
registered keyed hash permitted by crypto.af_alg_restrict; hmac(sha512) i=
s
unprivileged at default level 1. The path accepts user, logon, encrypted =
and
trusted keys; the direct stable trigger uses user or logon with Search bu=
t no
Read permission.
Suspected location: crypto/af_alg.c:lookup_key() and
alg_setkey_by_key_serial().
Proposed fix: require Read and accept only user keys for hash sockets, wh=
ile
retaining Search-based key use for skcipher and AEAD.
Mitigation: Do not use the by-serial option with ghash or other keyed has=
hes
until patched. KEYCTL_READ behavior is unaffected.

Changes since v1:
- Restore -ENOPROTOOPT for unsupported key types on every socket type.
- Update Documentation/crypto/userspace-if.rst with the hash-socket Read =
and
  user-only rule while retaining the skcipher, AEAD, and RNG Search rule.

The v1 submission had message id
<20261210013316.3475918-1-jamesburton@meta.com>.

James Burton (1):
  crypto: af_alg: Require Read permission for keys used by hashes

 Documentation/crypto/userspace-if.rst |  6 +++---
 crypto/af_alg.c                       | 15 ++++++++++++---
 2 files changed, 15 insertions(+), 6 deletions(-)


base-commit: b83b037f934ea2bca81cc159e11e6814bb435ac7
--=20
2.53.1-Meta


