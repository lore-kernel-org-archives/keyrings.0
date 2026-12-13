Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797142121;
	b=MpEkccbuMWRHtYEuiwEwm3Opb2YrprXAYg4bzl428bZde8YA1Fae/KTfSGt7sS2/bFrB
	 6JDv8gJxVPBcLUQwyYLyOPxqxGwvB5fWcifsQd6nU/+dAqAFZvkqOY5p23aUpMQEcH6XL
	 2hgGnd6HhFgzASMmAa+ewGQ0kayRmxw+dZJQ/ABsgSXLm3s6JPEDtrx1xp3PapmsE3XdC
	 CIbFwyoJYm7Z6IinSBBbbAwzPzGkTAucu4flMI3V5tL2OeUjgClfuiS37nIiiMV+64dNT
	 TDHspeKxqYF+aNZ5hgEa+GL7xXDKpAICFdbnG9XFbkJuO2A7PciZBcIalDrbRX+qs8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797142121;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=BZsRpdNlOULHlxppsLVZTuEh+iip3hcFY/IuMuQxTis=;
	b=J77jdHGP78fRIIn57T61BnhqDK85Y+wYlA1oK55AHTTExI69Aql6l0mRWitM1sEj0JMZ
	 55LPr+5lXox4ra1oCWuZzWo5PkV30z9hwel7SUBU9yDjtzaVDy8eIRfDvrm9DvrSe1mIv
	 jczLVF1ZzEnS/Tt8Vg1ad2cBhiCiLBFw2OVw4EoZgfytHpzwYcyBYmPolnkwSBNql/FZm
	 uAdXWVzCL5NtdtY0WS4W6PPqYHnHcG319uDXPclBqG5qHiKRii5KhZcYZ1zSGBUXr4WQC
	 FZWAyx/GUvO6J0Oh60p2P41pen0px1A6LWofSajQ0Y1ovykSzWX5NBtny6I3oqBMPbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kPBErvxW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id AB8EE606A31D;
	Sun, 13 Dec 2026 06:08:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kPBErvxW
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id C02931F00936;
	Sun, 13 Dec 2026 06:08:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797142121;
	bh=BZsRpdNlOULHlxppsLVZTuEh+iip3hcFY/IuMuQxTis=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kPBErvxWa3GnO3ZFUpl+eizClTQKYUpDp6ZW5em+Rgib4KHYKkkY8DBcggF6ktBir
	 6jboE8Ev+dNX5SbBivOLRBGB4zod3Jpzerq4cugDEWdqQ6wMJ21LinJBOzMRYC4u6v
	 LOGHA/VtVSR8kiu22nYCCE3+dcWFj9/JgH5eGmgnsc8xR2h860V216DC4xBz6oSHF9
	 d7dJ5E6FWLVkeemYcGiLsA1IqhIW7fBCPTx6ldsBFxO7jJdywXXC2RqcwZjPa6baK8
	 H1KuQTKRkkFx0LYQ3AwtlSUtiXLTEq8nz9BIPnvIRYT4zPXNg310tOXvFWzCT0SfYP
	 9v3QdmxgCNa6g==
Date: Sun, 13 Dec 2026 08:06:08 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: linux-integrity@vger.kernel.org
Cc: Eric Biggers <ebiggers@kernel.org>, Jason Gunthorpe <jgg@ziepe.ca>,
	Jonathan McDowell <noodles@meta.com>, keyrings@vger.kernel.org
Subject: Re: [PATCH] tpm: Re-use struct tpm_buf instances when possible
Message-ID: <ax410AolwsOTfEJ7@kernel.org>
References: <20261213054416.676695-1-jarkko@kernel.org>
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
In-Reply-To: <20261213054416.676695-1-jarkko@kernel.org>

On Sun, Dec 13, 2026 at 07:44:16AM +0200, Jarkko Sakkinen wrote:
> tpm2_flush_context() allocates an 8 KiB buffer for a 14-byte command.
> If the allocation fails, the handle remains loaded in the TPM.
> 
> Reuse the command buffer from HMAC session setup or trusted key
> unsealing for TPM2_FlushContext. Where no buffer is available, use
> a stack buffer sized for the command header and handle.
> 
> Pass the command buffer to tpm2_load_context() as well so that the
> resource manager can restore all objects and sessions in a space
> with a single allocation.
> 
> Cc: linux-integrity@vger.kernel.org
> Cc: Eric Biggers <ebiggers@kernel.org>
> Cc: Jason Gunthorpe <jgg@ziepe.ca>
> Cc: Jonathan McDowell <noodles@meta.com>
> Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>

It's good time to improve code that intersects with tpm2-sessions, as
it is possible that some of the code might end up re-used some day.

I'll do gradual improvements when something obvious shows up itself,
and see how that saturates over time.

Br, Jarkko

