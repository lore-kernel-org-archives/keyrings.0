Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798527506;
	b=wz6LyNFiHRhIX7eRl+CfxgofRMmsI09ZNtQDSqtJQ2h85eDGHSKFEdrV8A9/jz11gFA4
	 Qi9gg0MDoLS/0TOvIpnG1fnnq+Xn+73ogzrSxFd3mLVFeYzdQDg72V5DTSa3jdnJfJcHj
	 jEI9Flnsd3MXPQHGUu/zwJaRukhvMeuJSW1TOe/Z3gt+qzCCpEhRRgbUNcVT1dAQDjGqD
	 SAdSpqrqQlfvGN/OoUXmfTYD+sHnv6NbC7ZNi8QxUznwV6s5OU/8a4GmZHrfW/RWlVZF+
	 2DbTPl2KFuJp7hbX1KNx3VkDB1S4nh3Ax0XpRa7Am7mf35hCNuq4rgp5uO4FXa/qr+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798527506;
	h=DMARC-Filter:X-UUID:X-CTIC-Tags:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=3dLpCzgn9i29a498YiwFEHmd81pTvrqXWSnf4URW2rw=;
	b=v1E1yFoF7ZLS/XI2NHY6pq+1oLHveMDOsyeC4VvfHP0o4EcNg6+YzXk33vtNFQADFm73
	 pcOw0AEtcg18a/U/BKRedJZ7+DV+RhLlAdRbwih7EL1CBdH8XoOHgIGmZHY9LWKzA3Cvf
	 uvcuDWWDE5/BRw/RuAk438+N+1JONXh8JZ+yYmgAQPeNPXM0nGzvfIG6xl9MTMKHbdYRf
	 tHThgmiDZhkuOe3FtBMr84t/McthoZPJ9Y4VyKbEPxj8ivzQPnGr2Bqr0p/yscqtR8M61
	 msgDf5Iprw85MdZj9jO8xrNzSTAsW80TVvT5a73aJv7eJ5ZqSZxH6cYBbLJfe2uOYwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25DEF606A330;
	Tue, 29 Dec 2026 06:58:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25DEF606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 390fa340035511f29a56ed5b684f684d-20261229
X-CTIC-Tags:
	HR_CC_COUNT, HR_CC_DOMAIN_COUNT, HR_CC_NAME, HR_CC_NO_NAME, HR_CTE_8B
	HR_CTT_MISS, HR_DATE_H, HR_DATE_WKD, HR_DATE_ZONE, HR_FROM_NAME
	HR_SJ_DIGIT_LEN, HR_SJ_LANG, HR_SJ_LEN, HR_SJ_LETTER, HR_SJ_NOR_SYM
	HR_SJ_PHRASE, HR_SJ_PHRASE_LEN, HR_SJ_PRE_RE, HR_SJ_WS, HR_TO_COUNT
	HR_TO_DOMAIN_COUNT, HR_TO_NAME, SA_TRUSTED, SA_EXISTED, SN_TRUSTED
	SN_EXISTED, SPF_NOPASS, DKIM_NOPASS, DMARC_NOPASS, CIE_BAD
	CIE_GOOD, CIE_GOOD_SPF, GTI_FG_BS, GTI_RG_INFO, GTI_C_BU
	AMN_GOOD, ABX_MISS_RDNS
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:33f54721-982f-4516-93d2-7bc21198d03e,IP:20,
	URL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:20
X-CID-INFO: VERSION:1.3.19,REQID:33f54721-982f-4516-93d2-7bc21198d03e,IP:20,UR
	L:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:r
	elease,TS:20
X-CID-META: VersionHash:7db8b62,CLOUDID:16c82a9388d75f5a72caf0137d092e96,BulkI
	D:2612291458211NX2GS1I,BulkQuantity:0,SF:17|19|64|66|78|80|81|82|83|102|12
	7|153|841|850|865|898,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:0,File:ni
	l,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0
	,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 390fa340035511f29a56ed5b684f684d-20261229
X-User: maguicai@kylinos.cn
Received: from localhost.localdomain [(36.106.123.253)] by mailgw.kylinos.cn
	(envelope-from <maguicai@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1712609162; Tue, 29 Dec 2026 14:58:16 +0800
From: Guicai Ma <maguicai@kylinos.cn>
To: Mingyu Liu <Edwardliu0214@outlook.com>
Cc: Guicai Ma <maguicai@kylinos.cn>,
	David Howells <dhowells@redhat.com>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Eric Biggers <ebiggers@kernel.org>,
	Kees Cook <kees@kernel.org>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Randy Dunlap <rdunlap@infradead.org>,
	keyrings@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 2/2] keys: Add KUnit coverage for KEYCTL_MOVE keep guard
Date: Tue, 29 Dec 2026 01:58:13 -0500
Message-ID: <20261229065814.428241-1-maguicai@kylinos.cn>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <ME0P300MB06182735DBDF8B2BE3FBD4A3AA21A@ME0P300MB0618.AUSP300.PROD.OUTLOOK.COM>
References: <ME0P300MB061815853C12C1296917B8EDAA21A@ME0P300MB0618.AUSP300.PROD.OUTLOOK.COM> <ME0P300MB06182735DBDF8B2BE3FBD4A3AA21A@ME0P300MB0618.AUSP300.PROD.OUTLOOK.COM>
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Mon, Dec 28, 2026 at 22:41:07 -0500, Mingyu Liu wrote:
> Add keyring KUnit tests that exercise successful key_move(), rejection
> of moving a protected key out of a protected source keyring, and the
> same-keyring no-op path. Also check that a move is still allowed when
> only the key or only the source keyring is protected.

Thanks for adding the single-sided KEEP cases and MODULE_DESCRIPTION().

Tested on arm64 KVM (KASAN, PROVE_LOCKING, UBSAN) on top of 19ccdec18fd3:
- CONFIG_KEYS_KUNIT_TEST=y: 5/5 pass with 1/2 applied (4/5 without 1/2,
  failing keyring_move_keep_key_fails), no KASAN/UBSAN/lockdep warnings
- CONFIG_KEYS_KUNIT_TEST=m: W=1 module build and modpost are clean

Reviewed-by: Guicai Ma <maguicai@kylinos.cn>
Tested-by: Guicai Ma <maguicai@kylinos.cn>
