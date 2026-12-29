Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798512636;
	b=B1CDzRVTr/MXzcVZRRD+/jJUwE0r1K2UjN9BzK8I4FoD6HTIAcs1tbLJQn1pe3Gi7nLQ
	 RgSZV95k6FAh+SWiJZg8IZ7ePgrUI1QNR9deFkxRwLVCF/FITCFpaB9bOsx0yY9VbO/18
	 m7gfxKSf5z+iRJjHsRzyirM1QArRaLLLkXyif4g7+5oWeIpaivRcX8TA8iFbVVgUzI79h
	 zPwZW4Wbu4OMmAFTiP13It6/9bTNL7PWYRpHb8gwkxax5r2e9GGZVOw9ADln6Cn3nw56v
	 tZwaSWeyAcm3qTLStAKTgjAoQK4FeF5a01WIwKon5dl+kKnK92zMQZUhl1VbSOrlo8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798512636;
	h=DMARC-Filter:X-UUID:X-CTIC-Tags:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=bRWeWo7hIbHMu9T3S7Gss/bZSwnjGui9OGOYk+vVmmI=;
	b=Kp8/Jghq9T0SoD31urndfwgEFeXqzo9IE8I0/aonTUvwmKZoZipn9NhF4S38z49V1OW4
	 JEscfgESQEuzvONUjCETkfoL4yAXyKPBVzLx5N1BM7+myJCi7+Xbt/BgUO3kRqh36nlYT
	 fbSOpoH9MprreFWa5MZNJXu8joj6qvgD+uct9hdYfVROBfTJeVwVBK/2JiGaiO5MDZ9um
	 fgM5Vt/jroPFB+zL622SB4YqcyLS2PQOqM9ESw7lqT6dAa3BFB+179ZcUQuzxGYFwib0d
	 ZX/cDoIYWsR7TdWVI6zb4MT6EY7SX/UKc6EspU7bwr5C4Pv/cerHKvvj6f1Veg0w+XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07909606A31F;
	Tue, 29 Dec 2026 02:50:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07909606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 95db1eec033211f29a56ed5b684f684d-20261229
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
X-CID-O-INFO: VERSION:1.3.19,REQID:6b2c31b9-56f6-4422-b94e-f887fbf82418,IP:10,
	URL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:10
X-CID-INFO: VERSION:1.3.19,REQID:6b2c31b9-56f6-4422-b94e-f887fbf82418,IP:10,UR
	L:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:r
	elease,TS:10
X-CID-META: VersionHash:7db8b62,CLOUDID:0477fd48e82a121b7d080e4030f67262,BulkI
	D:261229105023GR0PZL36,BulkQuantity:0,SF:17|19|64|66|78|80|81|82|83|102|12
	7|153|841|850|865|898,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:0,File:ni
	l,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0
	,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 95db1eec033211f29a56ed5b684f684d-20261229
X-User: maguicai@kylinos.cn
Received: from localhost.localdomain [(36.106.123.253)] by mailgw.kylinos.cn
	(envelope-from <maguicai@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1580011846; Tue, 29 Dec 2026 10:50:19 +0800
From: Guicai Ma <maguicai@kylinos.cn>
To: Mingyu Liu <Edwardliu0214@outlook.com>
Cc: David Howells <dhowells@redhat.com>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Eric Biggers <ebiggers@kernel.org>,
	Kees Cook <kees@kernel.org>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Randy Dunlap <rdunlap@infradead.org>,
	keyrings@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Guicai Ma <maguicai@kylinos.cn>
Subject: Re: [PATCH v3 1/2] keys: Enforce keep guard when moving keys
Date: Mon, 28 Dec 2026 21:50:16 -0500
Message-ID: <20261229025016.326560-1-maguicai@kylinos.cn>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <ME0P300MB061857E1B9BEB770FD493DA7AA22A@ME0P300MB0618.AUSP300.PROD.OUTLOOK.COM>
References: <ME0P300MB0618DBEDFE7B0DB35A09285DAA22A@ME0P300MB0618.AUSP300.PROD.OUTLOOK.COM> <ME0P300MB061857E1B9BEB770FD493DA7AA22A@ME0P300MB0618.AUSP300.PROD.OUTLOOK.COM>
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

On Mon, Dec 28, 2026 at 04:39:03 -0500, Mingyu Liu wrote:
> @@ -1549,6 +1550,10 @@ int key_move(struct key *key,
>  	key_check(from_keyring);
>  	key_check(to_keyring);
>  
> +	if (test_bit(KEY_FLAG_KEEP, &from_keyring->flags) &&
> +	    test_bit(KEY_FLAG_KEEP, &key->flags))
> +		return -EPERM;
> +
>  	ret = __key_move_lock(from_keyring, to_keyring, &key->index_key);
>  	if (ret < 0)
>  		goto out;

On the two Sashiko comments: moving this check to keyctl.c would run
it without from_keyring->sem held, leaving the race with
__key_instantiate_and_link(), which clears KEY_FLAG_USER_CONSTRUCT
before setting KEY_FLAG_KEEP under keyring->sem.  keyctl_keyring_move()
is also the only in-tree caller of key_move();
turris_signing_key_release() calls key_unlink(), not key_move().

Keeping the check in key_move() and moving it right after
__key_move_lock() succeeds (ret = -EPERM; goto error;) puts it under
from_keyring->sem.  That closes the race, and a non-keyring argument
still gets -ENOTDIR first.  The patch 2/2 tests call key_move()
directly, so they keep covering the guard.

On patch 2/2, the tests only cover the case where both the source
keyring and the key have KEY_FLAG_KEEP.  Adding cases for a non-KEEP
key moved out of a KEEP keyring (linked via key_link()) and a KEEP key
moved out of a non-KEEP keyring (allocated with KEY_ALLOC_SET_KEEP)
would exercise both sides of the && check.

Thanks,
Guicai
