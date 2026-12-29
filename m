Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798527506;
	b=gbn3xbQulmF3nSdEzhhnL1UrvToP1pwxAIW66FdSbC6hZTpTZ07h5Gv+i/QfA4CKN6vO
	 Ks5vavIEJteNEIoodRCC47PQ98bHTpSSFxk0KGyWdbivbcaGTTyZfUwek0D67ZLQMn8VY
	 uIg6/t7l8cVN3+BHs1flK++P+TR8p4otqY0mtOgnIVs0V7u1LypTOJKMbHUHdPNWxPxk4
	 ZIg/gkhcjd/KUPM1CW6edWTdCWvf586jJVgdtBHvrSYFZp5dOll6+Lb0bAKwpid7MIDrI
	 30cf5tk2/QfzFA3ixr5icBU1XbYg//i94y0iqlcwmQ7L9XxzuKTnu+brUgRnzhXeetQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798527506;
	h=DMARC-Filter:X-UUID:X-CTIC-Tags:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=IAywfY/pRupju6X5StJHwNZ1iu2zaOXq1phoiO7cEn8=;
	b=P1AZOzen7vyR5DSHCV4tIdj4ijuvSf3LqIvaQpqFbzNIzvZwxuVVoAg2IC1by9ferbN0
	 7POwAJH1QtyvScXdt0GYE6WS/rGbrJHHFvJPyOMVkagfNcO9zK76gC5hg4Y7YPej2oowr
	 EFY0GSJwikPgsj0fh0b2f57YKLVSlF4BsOo9TkWjRpjTWaHJPDFvnSlXqXr84UNoQobrA
	 CmpXAMWMDJ6yXpu9V17FP95njxj5CM64UypgmCKN9LAllyIxSeSPKXkhVEoF12sJ25KxC
	 aHnAdXO+sWAN6c2bQ3xdvo+pUZ8TJ3P17yRoL/5QxJqQFImqrdzL5M6cB4K5t/G/BdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87C82606A31F;
	Tue, 29 Dec 2026 06:58:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87C82606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 376501f2035511f29a56ed5b684f684d-20261229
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
X-CID-O-INFO: VERSION:1.3.19,REQID:cf3e9e88-209e-421a-95bb-ec4e611ce14b,IP:20,
	URL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:20
X-CID-INFO: VERSION:1.3.19,REQID:cf3e9e88-209e-421a-95bb-ec4e611ce14b,IP:20,UR
	L:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:r
	elease,TS:20
X-CID-META: VersionHash:7db8b62,CLOUDID:dfcaa73753d114685c59f07843ce5fa3,BulkI
	D:261229145818TT10IKF6,BulkQuantity:0,SF:17|19|64|66|78|80|81|82|83|102|12
	7|153|841|850|865|898,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:0,File:ni
	l,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0
	,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 376501f2035511f29a56ed5b684f684d-20261229
X-User: maguicai@kylinos.cn
Received: from localhost.localdomain [(36.106.123.253)] by mailgw.kylinos.cn
	(envelope-from <maguicai@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 542555072; Tue, 29 Dec 2026 14:58:13 +0800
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
Subject: Re: [PATCH v4 1/2] keys: Enforce keep guard when moving keys
Date: Tue, 29 Dec 2026 01:58:11 -0500
Message-ID: <20261229065811.428210-1-maguicai@kylinos.cn>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <ME0P300MB06185D5F57F76AAF9D386CDFAA21A@ME0P300MB0618.AUSP300.PROD.OUTLOOK.COM>
References: <ME0P300MB061815853C12C1296917B8EDAA21A@ME0P300MB0618.AUSP300.PROD.OUTLOOK.COM> <ME0P300MB06185D5F57F76AAF9D386CDFAA21A@ME0P300MB0618.AUSP300.PROD.OUTLOOK.COM>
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

On Mon, Dec 28, 2026 at 22:41:06 -0500, Mingyu Liu wrote:
> Check the flags after __key_move_lock() has taken from_keyring->sem.
> __key_instantiate_and_link() clears KEY_FLAG_USER_CONSTRUCT before it
> sets KEY_FLAG_KEEP on a new key, while holding the semaphore of the
> keyring that the key is being linked into. A check made without that
> semaphore can run between the two, miss KEY_FLAG_KEEP and let the move
> go ahead once the semaphore is released.

Looks good to me now.  The check runs with from_keyring->sem held and
the -EPERM case unwinds through the existing error path.

I ran the KUnit suite from 2/2 on arm64 KVM (KASAN, PROVE_LOCKING,
UBSAN) on top of 19ccdec18fd3:
- without 1/2: keyring_move_keep_key_fails fails, 4/5 pass
- with 1/2: 5/5 pass, no KASAN/UBSAN/lockdep warnings

W=1 build of security/keys/ is clean.

Reviewed-by: Guicai Ma <maguicai@kylinos.cn>
Tested-by: Guicai Ma <maguicai@kylinos.cn>
