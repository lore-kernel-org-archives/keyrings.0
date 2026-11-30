Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796026590;
	b=rlhclMNF3Iy7UIKgiHmmC38yEZirsJgo6+iEiCcVLvWk+1Qzgi+saHVkSw8br4NZoAv8
	 tNNmkr0wcVGLddnv/xw52uNlS4u525dNoWztTEbnBPY+H7bN/ZANQmiet20Rv25ZLqn2h
	 e2OQ/XZ7B61p/OEVsgHdodsGfqOrmtJXVkAkcqFiStPgIVWVKV5wLNiQ1LFEVV0CBdZn7
	 YMnmN85FWUYprRmKjItbiEub0+PtuW6VKxbvc+24ND0MXaRbKfqD/pQSJ7Kyz03Kz9NZn
	 JINaHXR53ti3O6f2U18qxEbuym5BMuz2OKMnTYIiPKuuLrcX8ovJBP+B68lzo6gXUmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796026590;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:X-CID-META:
	 X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iPv52s0molCX8ErBB5BWPjlyfbvwW2c2XjB++HYVIkw=;
	b=gABP+jI9BcYBCIXjEGU9DRxvJcfvAU+A9VKVNsmUMty2LQZm+Uv6OWQwzQnJibHXPMNt
	 xe8GPEk0n0b8npgatf2IAvkc0CaeT6O2eAJ583cQ+ChKmnWtLI/UzkhS4eezFIduQeHmm
	 R1w6usFL5MzaTDQbGrnVoE7ysMk7AhlyoBkTvAKKaC63efPYNoXlosKj/nQ1HlQ9B0knG
	 edpDb2xLRiFg0/UtJKh1HC7KfvhKDnZA3yeQ3YsI+8flf9ZSakbQ1RCUMoU9lfqNfLUNk
	 oHGLEM2n2TUegNbdQAlkr+sHKCsVqB9xTa5B7VUTowRjAy9M3z6Y/8FyPRZMND0k20g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADFCB606A31C;
	Mon, 30 Nov 2026 08:16:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADFCB606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 525f0276ec9611f19a56ed5b684f684d-20261130
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:4b618477-f7d5-4a5c-a05c-a24166ab2679,IP:10,
	URL:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:5
X-CID-INFO: VERSION:1.3.19,REQID:4b618477-f7d5-4a5c-a05c-a24166ab2679,IP:10,UR
	L:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:5
X-CID-META: VersionHash:7db8b62,CLOUDID:7fec3002534f45bfafaccbb329629fc3,BulkI
	D:261130161622L66DIFV9,BulkQuantity:0,SF:17|19|66|78|81|82|83|102|127|136|
	153|850|865|898|915,TC:nil,Content:0|15|50|99,EDM:-3|-100,IP:-2,URL:0,File
	:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DK
	R:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 525f0276ec9611f19a56ed5b684f684d-20261130
X-User: maguicai@kylinos.cn
Received: from localhost.localdomain [(106.47.122.227)] by mailgw.kylinos.cn
	(envelope-from <maguicai@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 181386481; Mon, 30 Nov 2026 16:16:19 +0800
From: Guicai Ma <maguicai@kylinos.cn>
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: David Howells <dhowells@redhat.com>,
	keyrings@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v7 01/14] KEYS: Move key garbage collection to a dedicated workqueue
Date: Mon, 30 Nov 2026 03:16:17 -0500
Message-ID: <20261130081617.212161-1-maguicai@kylinos.cn>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261129170543.2915157-2-jarkko@kernel.org>
References: <20261129170543.2915157-1-jarkko@kernel.org> <20261129170543.2915157-2-jarkko@kernel.org>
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

On Sun, Nov 29, 2026 at 07:05:30PM +0200, Jarkko Sakkinen wrote:
> Allocate a dedicated key_gc workqueue in key_init() with WQ_PERCPU to
> preserve the per-CPU bound execution and cache locality of
> schedule_work(), and queue key_gc_work onto key_gc_wq.

key_init() runs before rest_init(), so key_gc_wq is up before user keys
can be created, and I didn't spot any leftover schedule_work() sites
under security/keys/.  Booted and ran the v7 keyring_gc branch at
977007b8a422 on arm64 KVM with KASAN, lockdep, UBSAN and kmemleak
enabled without warnings.

Reviewed-by: Guicai Ma <maguicai@kylinos.cn>
Tested-by: Guicai Ma <maguicai@kylinos.cn>
