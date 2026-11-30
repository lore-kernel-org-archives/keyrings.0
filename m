Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796027137;
	b=nXPDjLVeMJ0r4mf9ilNHfTQzp8WuCRmjqwXATJZPafJKH1wRnDmN58XTQTCDWT2yt+Xc
	 1t5JGdPQLRpNzyA/gDhecJtmVJfbGF1YHusyqKahSvA7TjzdXbVkDzlREKIvK3SG8JtSG
	 Wupnjfjf06JootJTdVz1LCXduqwgK0hGZS/efWBSroHIO0C2PTiGwH0r+oZypnTcqZ+6o
	 sD+ul1i1wX9eQG/aRxx2D670/G4ESYSetQUEmeIePbRba1Le1vQWVEIyQAKrRESZZCtjC
	 VQSNCX8RhqETunbcY7CpokWmZbGhl2xMDvPC6qPedmD0hE+McEUjdQUr/MuDxjAXgDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796027137;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:X-CID-META:
	 X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sGtt4iUlbN4sJyR0J0Vgb8BqUptXk+fiXuorv1qECD0=;
	b=pErOmdTFFayteNBm4ev/wsZC2b7kwW+8AACY4Mx/B3fvsSXNqlh6jOTXR0Hao1bXmeHz
	 k8WD823dTXJdd2gqTRwWeSozvaFTPHtVSj9Q8hleDviVBNy+CD8GNs+AHLT+komT1vCnk
	 RdZeCSmUPJgq8CP+kKA3LZZ8Ps62T38kXtzff9SOadsswvS0mJIhhDQe0hcKSnx1gl3Na
	 OJRByjb62RX41DojM5I/6qV6gwxXaOSEgDvMqaK9iv/okrEgHUwpw8YoXVoxHSRkmHUV8
	 xNd4vZBlfymPzLenxUNxR/NxAxiSQCc5L6S+MG+sXp3a1SgVkeuOgOlwCYOCOqPyMoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75E87606A31C;
	Mon, 30 Nov 2026 08:25:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75E87606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 98ece932ec9711f19a56ed5b684f684d-20261130
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:5bd512e7-f3a8-4bc2-bdc0-6f90413dacc2,IP:10,
	URL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:10
X-CID-INFO: VERSION:1.3.19,REQID:5bd512e7-f3a8-4bc2-bdc0-6f90413dacc2,IP:10,UR
	L:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:r
	elease,TS:10
X-CID-META: VersionHash:7db8b62,CLOUDID:4db5d44329bc8e424054df6668c4e17e,BulkI
	D:2611301625315POY0TF2,BulkQuantity:0,SF:17|19|64|66|78|80|81|82|83|102|12
	7|153|841|850|865|898|915,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:0,Fil
	e:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,D
	KR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_FSD,TF_CID_SPAM_SNR,TF_CID_SPAM_FAS
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 98ece932ec9711f19a56ed5b684f684d-20261130
X-User: maguicai@kylinos.cn
Received: from localhost.localdomain [(106.47.122.227)] by mailgw.kylinos.cn
	(envelope-from <maguicai@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1343431692; Mon, 30 Nov 2026 16:25:27 +0800
From: Guicai Ma <maguicai@kylinos.cn>
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: David Howells <dhowells@redhat.com>,
	keyrings@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v7 02/14] KEYS: key_garbage_collector(): process in chunks
Date: Mon, 30 Nov 2026 03:25:25 -0500
Message-ID: <20261130082525.212531-1-maguicai@kylinos.cn>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261129170543.2915157-3-jarkko@kernel.org>
References: <20261129170543.2915157-1-jarkko@kernel.org> <20261129170543.2915157-3-jarkko@kernel.org>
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

On Sun, Nov 29, 2026 at 07:05:31PM +0200, Jarkko Sakkinen wrote:
> Resolve the problem by processing in chunks:
>
> 1. Declare a static variable key_gc_work, which owns the garbage collection
>    in-flight state, and key_schedule_gc_work() for re-scheduling the work.
> 2. Define KEY_GC_CHUNK_SIZE, set to 64 keys, as the bound for the number
>    of items scanned and destroyed.

Walked through the chunked state transitions, KEY_GC_REAP_REQUESTED
wakeups, and gc->end expiry tracking.  Also ran multi-chunk expiry and
unlink churn on arm64 KVM with root_maxkeys=4096 and gc_delay=1 under
the same KASAN, lockdep, UBSAN and kmemleak setup with no warnings or
leaks.

Reviewed-by: Guicai Ma <maguicai@kylinos.cn>
Tested-by: Guicai Ma <maguicai@kylinos.cn>
