Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798871194;
	b=cfgIrZypWz2nZoNWvGEEj1rObwegnab21nF/6gUg0WfJLrmGJwr/EPpkLANWwajadDe5
	 OYH9y+/MSPPHDHqbRcZF7B0r4RCxOxudBhkapEIQ95AtaD7LsdHLRKlev8IEmMtuKc26U
	 1RyPqcrqXOeky5mQL3qLmdZIDk83OQRcFXIZsAWrN3YVx3c56uq1vQJn7Qu9YUCLnXSHS
	 RH83PGOW0R7Q9fpXXsSqd+j3byWtrzGh5uYo0IGkmou/3ae8Ah6ZKHPs4rlMjJUVMvnFp
	 7wruN0MqRMMP2S6G56dR0Jau2b9/+QvUIn9/tlJ4vAP8m3s2TUA0gL457bbPcDIZodA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798871194;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:X-CID-META:
	 X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=siS4fSevVpAwl91qvR52r3to59+CZMwuMIZx0LFjLwg=;
	b=3icrp3JihuIjdFlAZj+bcxrzzewN4DQywGagiYkXMKtys5Agm3FAsIk5emvZ09nx9RBb
	 arC77HvqYwU7/lH281w7m2/xlbZQ9MZLBIWIonE/EclRzterTy1EPVT6WtUj6JCJEdfne
	 HtswVDgdeek1TGSqw69ofypv0wrXy2iAgunmtV2rY9gC+24h5P7pu0RVGTwJvk2UkraX4
	 KS0ciFVOJpIAW0LmNz0dhEn4vxGpm0YclTkNXEj9Rfaqg2GwLczRh8LhGIvLJBWCCIzQ/
	 L1SL2ttXNs9npIvfOya3DEscdYIojSs02rM7V8Et3yuxoYFFyyXUUpj1DaV3OlJML0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F453606A31F;
	Sat,  2 Jan 2027 06:26:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F453606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 6ea996b4067511f29a56ed5b684f684d-20270102
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:25bf8592-8f8a-40e6-a64c-be3946fea7c4,IP:10,
	URL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:10
X-CID-INFO: VERSION:1.3.19,REQID:25bf8592-8f8a-40e6-a64c-be3946fea7c4,IP:10,UR
	L:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:r
	elease,TS:10
X-CID-META: VersionHash:7db8b62,CLOUDID:032216cc3da4d054f387f1f9d85c4dd0,BulkI
	D:270102142627IG0O1N4N,BulkQuantity:0,SF:17|19|66|78|81|82|83|102|127|153|
	850|865|898|915,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:0,File:nil,RT:n
	il,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0
	,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 6ea996b4067511f29a56ed5b684f684d-20270102
X-User: maguicai@kylinos.cn
Received: from localhost.localdomain [(106.47.120.178)] by mailgw.kylinos.cn
	(envelope-from <maguicai@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 488837101; Sat, 02 Jan 2027 14:26:23 +0800
From: Guicai Ma <maguicai@kylinos.cn>
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: David Howells <dhowells@redhat.com>,
	James Morris <jmorris@namei.org>,
	Paul Moore <paul@paul-moore.com>,
	"Serge E . Hallyn" <serge@hallyn.com>,
	keyrings@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v11 03/15] KEYS: Run garbage collection on system_dfl_long_wq
Date: Sat,  2 Jan 2027 01:26:21 -0500
Message-ID: <20270102062621.1790637-1-maguicai@kylinos.cn>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20270102041823.1606873-4-jarkko@kernel.org>
References: <20270102041823.1606873-1-jarkko@kernel.org> <20270102041823.1606873-4-jarkko@kernel.org>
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

On Sat, Jan 02, 2027 at 06:18:11 +0200, Jarkko Sakkinen wrote:
> A key serial tree scan can occupy a per-CPU worker for seconds. Queue
> the collector on the unbound workqueue for long-running work instead.

All five queue sites use the same workqueue, so the collector
still can't run concurrently with itself.

I tested patches 01-04 on top of 19ccdec18fd3 on arm64 KVM.
Concurrent key expiry, unlink and invalidation ran without KASAN
or lockdep warnings.

Reviewed-by: Guicai Ma <maguicai@kylinos.cn>
Tested-by: Guicai Ma <maguicai@kylinos.cn>
