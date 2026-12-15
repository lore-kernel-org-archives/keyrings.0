Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.10.199.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363010;
	b=26lw4nzCuDWbGoUkOI8JASvHkpPnJ/pn2JJy6ymgEJHOwaMbYAm8Yew5SqIbkAqvpApP
	 WyrLtXD6dvrJebSP3apTDTVDSNIjUtfMPpZVjI9dPJ/C8kCw0RaiAqLnAzXlP8VI+PW28
	 KYAVCLB9tRsg0ncKl+3xbKJ2Zd0sxrf05GCvKzQ3CTJvmCjZShT1VGKWgzdlpGEQjoJ3G
	 drl21JCyu3zcVvTULxidn9cwTHIRAxFKE/IqV/vu4FMixyjS6WlyB4r7lTsrChDENQj5o
	 5Zd2GRT/GXe7VESLoOeGITEw3rO8Sdi7HzPc4ytKH5405RXtCYXNMktRuL7+276GKrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363010;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=JOL233ed6K9pHSUe2K8RohSM0EIP00Ch9y/HWpFzRBY=;
	b=o9Kdpq0unV2tuTtDjC4HXePs3qMTKxImola6HKkvv7wwfZVFMMF6ztegAhnAp8Lc1GtF
	 VAIpm9jMpdyPqlIF916ckZGcdS5W0yfp+SnESwV7fOAiIx+IEfDAGcupxPAsDTvUB7+go
	 H1RJRoRh4eVOyXCcq/FcwadOhgBYLCJZCpwwAGSrka8qBPdCfoBRf+NEqXHMTBYwt5dJE
	 hUHtIq8PpK8zAKGfB7AwmO1pxm2Lb1oY0kIRLl46rJw/l65d10ZmPglVwbaPqj8rr5ZM/
	 JtUM+laWcy3mGHTHPyVe3BdQTpk3wps9srBES1ZeG4a32mTyjKvkKTwBizepzEmLKqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=njh.eu;
	spf=pass smtp.mailfrom=njh.eu;
	arc=none smtp.remote-ip=85.10.199.6
Received: from mail.notjusthosting.com (mail.notjusthosting.com [85.10.199.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93238606A331;
	Tue, 15 Dec 2026 19:30:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93238606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=njh.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=njh.eu
Received: from dynamic-2a02-3100-1ace-8b00-f606-adec-f3fd-b6f9.310.pool.telefonica.de ([2a02:3100:1ace:8b00:f606:adec:f3fd:b6f9] helo=vlap)
	by mail.notjusthosting.com with esmtpsa (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
	(Exim 4.89)
	(envelope-from <v@njh.eu>)
	id 1xdYDu-0003pe-H1; Tue, 15 Dec 2026 20:30:06 +0100
Date: Tue, 15 Dec 2026 20:30:05 +0100
From: Volker Diels-Grabsch <v@njh.eu>
To: sashiko-reviews@lists.linux.dev
Cc: Mimi Zohar <zohar@linux.ibm.com>, David Howells <dhowells@redhat.com>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Eric Biggers <ebiggers@kernel.org>, keyrings@vger.kernel.org
Subject: Re: [PATCH 6.18.y] KEYS: encrypted: Add soft dependency on aes
Message-ID: <ayGVPXVnZFwD74y6@6153f789-1cf1-4ca3-8cea-6fa7ae195a8b.njh.eu>
References: <ayGJVuk8EZ_9y6We@6153f789-1cf1-4ca3-8cea-6fa7ae195a8b.njh.eu>
 <ayGKzOJxIhg_xBmg@6153f789-1cf1-4ca3-8cea-6fa7ae195a8b.njh.eu>
 <sashiko-outbox-271289@kernel.org>
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-271289@kernel.org>

sashiko-bot@kernel.org wrote:
> - [High] keys: missing Signed-off-by trailer in commit message

Whoops, that was my mistake. v2 will carry it.

> - [Medium] keys: encrypted: MODULE_SOFTDEP omits ecb needed for generic
>   cbc(aes)

Confirmed. On v6.18.68 with CRYPTO_ECB=m, "pre: aes cbc" still ends in
"failed to alloc_cipher (-2)", and "pre: aes cbc ecb" loads. My test
configurations all had ECB built in.

Together with the finding on the mainline patch, this shows that a
list of soft dependencies is too fragile here. v2 of the mainline
patch will remove the allocation from init_encrypted() instead and
apply to 6.18.y unchanged, so please disregard this 6.18.y patch.


Best regards,
Volker

-- 
.---<<<((()))>>>---.
|      [[||]]      |
'---<<<((()))>>>---'
