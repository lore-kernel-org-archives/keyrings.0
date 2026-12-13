Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797142545;
	b=oAi/SJoDM0CbzQTo/HVK1y7oRRXX/uNaJ/5CP5EJjh33YagkboSErXp+Bxjvt3OC8GIT
	 01Ar9gb90LGhtOvwJ+y+W9VUnQJlJGWFY2NoYp7zzNmAgiltF2xIIEn1iXAmck+llKBVT
	 zYZT9VqEmkWZFlfiClsbT/N463I1iYogZrG6S4cc9aLiMSSznlMt+bV7/fIAIqCMJSlu+
	 SArhJxl6OmYFy5lVP9rapP7lbz4r6xjDyXDgevDigmjhQE7qeKQBcZCmywlADaTCJwIiP
	 qZFiZU+wEHJd1tUD2JDwXzfkyLbuONR2BUU+memiasN7p/9iToj0ihLZD1CaEd57dKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797142545;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=n9K/H8oOcZ8D7Q38e1Sk/mat5IFziPiz4I9m6mQRKN8=;
	b=M9nlV3w7sVzd5P9+YxI1foP+MSS+BQqhseKqnYpos9zoeopXfL96RCAfmCVPzVktsB2L
	 zeWckEwJHLvE2ZkumX+80v/hTlZUXi9S5cQ56ebLbGNUYmzIjxwYdDmGIg4EX95B6o7yI
	 YEON/eL+fYt4kq4RlEGmMAF/MF1Br/hwFCIQcWMZjmLYTQ1lTofDsTzq3vI8sKX2iZDpb
	 jy+1h9qhrHdH/vKANqD3mLbCiBwiaHqKuQfAyCARl/N2mkdcQP0PRWkYPYVJ1a8CTPMpR
	 qQwmrojBZgIBLuau6NuEL8fhatEdlM4sjYqho6GjPlYZaH9S5PRkwtX3epcLAUlk3Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XHinDnMF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 2F733606A31D;
	Sun, 13 Dec 2026 06:15:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XHinDnMF
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 3D3A21F01562;
	Sun, 13 Dec 2026 06:15:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797142544;
	bh=n9K/H8oOcZ8D7Q38e1Sk/mat5IFziPiz4I9m6mQRKN8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XHinDnMFJKKBK68obSfycag7W7IOci3b9wpNgFDD/111/jxXCDm0xm9zXU74rBb0H
	 kZ/ouWaFyclq7QoaMSDp1CkQivyFcmO63aU69YNz7fpCKsEdR6quexRNQikIMf0Ri5
	 9cEBksB1t2e+Xpt/UYryZ0P/TVBmD9v3/BqC7ji2d7nL/e5lw4Fg4Jb3sPOWdKz5vG
	 CYt9+xu2bmIfCOsmNvBI+WSs+ScxuSyYgWCBb1lvyY0IAr2KcBK3Mq7JzD1u1eu5gL
	 dZNIrKrG5OD5kbj6PpNZczv1JzFNigqFLdldwLP/LDE6eqCXX4EF+fXEuF+QpglmHP
	 I7FC3FErB2YzA==
Date: Sun, 13 Dec 2026 08:13:12 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: linux-integrity@vger.kernel.org
Cc: Eric Biggers <ebiggers@kernel.org>, Jason Gunthorpe <jgg@ziepe.ca>,
	Jonathan McDowell <noodles@meta.com>, keyrings@vger.kernel.org
Subject: Re: [PATCH] tpm: Re-use struct tpm_buf instances when possible
Message-ID: <ax43eFQ5FZSoM8_U@kernel.org>
References: <20261213054416.676695-1-jarkko@kernel.org>
 <ax410AolwsOTfEJ7@kernel.org>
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
In-Reply-To: <ax410AolwsOTfEJ7@kernel.org>

On Sun, Dec 13, 2026 at 08:06:12AM +0200, Jarkko Sakkinen wrote:
> On Sun, Dec 13, 2026 at 07:44:16AM +0200, Jarkko Sakkinen wrote:
> > tpm2_flush_context() allocates an 8 KiB buffer for a 14-byte command.
> > If the allocation fails, the handle remains loaded in the TPM.
> > 
> > Reuse the command buffer from HMAC session setup or trusted key
> > unsealing for TPM2_FlushContext. Where no buffer is available, use
> > a stack buffer sized for the command header and handle.
> > 
> > Pass the command buffer to tpm2_load_context() as well so that the
> > resource manager can restore all objects and sessions in a space
> > with a single allocation.
> > 
> > Cc: linux-integrity@vger.kernel.org
> > Cc: Eric Biggers <ebiggers@kernel.org>
> > Cc: Jason Gunthorpe <jgg@ziepe.ca>
> > Cc: Jonathan McDowell <noodles@meta.com>
> > Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
> 
> It's good time to improve code that intersects with tpm2-sessions, as
> it is possible that some of the code might end up re-used some day.
> 
> I'll do gradual improvements when something obvious shows up itself,
> and see how that saturates over time.

And also put out couple of patches for /dev/tpmrm0 and couple of tpm_tis
patches, along the lines. I'm looking at stuff that came to mind while
reviewing lockdown-hibernate, or those changes as a loose roadmap.

Br, Jarkko
