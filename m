Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797122868;
	b=DRTiEH/xaouc8WuMJOFrB9kyXIZ/3t/XdmPUahBkZs6Ap/l6DyN0aR+qeV34IYN8dPPy
	 YObmpM829I7vJm43TjZ1QVuMJF9hkXYb+mAcVeC7iBqr+6c/vEdFJDeOrwQKgUlgufGga
	 syT+2iJjQUy2qOy71RjZsNCihvqdgp5WINuYw3WYSDWXvuDA0skmJOb1Zm6YQ52m+Y/mY
	 KmPCYp2rdDfp+DVrMzISklFPa+1qhFlMRWQRfPPW90vrTF6YtOTUu+6ELyydc0iWBj9pG
	 0a19aQlJeCYWbBhiJ8VoJ4mRNtrS237AKRxfR8LlKn/0ybg1gqU9vpMF36ujcOluWlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797122868;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ZJglg0uAX6dhBZdS3cm5+MIrqN+a6ZZwJuFID8lTQK4=;
	b=1l9dkBinhyWeYT78V4Lo2sxgc0f7zfiVy8zh2Z5jGTwtmB4HETEEvosWZjcv/1527dQH
	 JqmxsV7LC1VWAslCVAW6PSY00xGgcOrmFjRqeq8DmiLlP/ywZMsx2hSguZx0qzOkl6xoD
	 1MO28kQf3be28anDyl2uBFkiG6VYGWOMNojHH7uAugHjGjtBOBexfQCHVb+X9QZ/QnRWS
	 8iRR/MtIQP9c9lalOfmYVOoK5LXxJ2MRAdioEqODCv7AhsT2Sy1xYSrtzfxXgxV9sNFcR
	 FspIjw2PGxGiIXeCwvAjQjEy7ZDTeVCEYPuIij9thqVOFERc784l8Ad0cy7pfGnfjvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="YoWFsnh/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 54350606A31D;
	Sun, 13 Dec 2026 00:47:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YoWFsnh/
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 5CC561F01562;
	Sun, 13 Dec 2026 00:47:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797122867;
	bh=ZJglg0uAX6dhBZdS3cm5+MIrqN+a6ZZwJuFID8lTQK4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YoWFsnh/OTA5/57idlOIhJ8/4afGBTatvACmD9RrokHNnvI387xBstENHQCZV2hl6
	 aBva7mBqfxsAFr5VIn4t+mDSgVSVy9rVvKbOS5L3M3jHgm/h49WmST4V6ailskfHz3
	 h6Zo3pS0KET3L97ySiqU43OUM5bFTIQf9CHIlk35rE29U8GROh6m1l/nxXJKLmR2Mo
	 rfyuEcknRuy4tLCuglvukoAklm07XI0Sj2ceEHVgXqEdKFSbbk4aqcy4WKJiBkFoa/
	 B65szXuB9OJwmtx8a5dhnBl99nmpaQ6LnOB2R1WOcEKadaPU2T7nnE2JKA0by/oy/u
	 PP5iRvxJREhWw==
Date: Sun, 13 Dec 2026 02:45:05 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: keyrings@vger.kernel.org, linux-security-module@vger.kernel.org,
	David Howells <dhowells@redhat.com>,
	James Bottomley <James.Bottomley@hansenpartnership.com>,
	James Morris <jmorris@namei.org>, Jason Gunthorpe <jgg@ziepe.ca>,
	Jonathan Corbet <corbet@lwn.net>, Mimi Zohar <zohar@linux.ibm.com>,
	Paul Moore <paul@paul-moore.com>, Peter Huewe <peterhuewe@gmx.de>,
	Randy Dunlap <rdunlap@infradead.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shuah Khan <skhan@linuxfoundation.org>
Subject: Re: [PATCH 2/2] tpm: Replace CONFIG_TCG_TPM2_HMAC with tpm.integrity
Message-ID: <ax3qkaXDobCEfQbC@kernel.org>
References: <20261213002951.116290-1-jarkko@kernel.org>
 <20261213002951.116290-3-jarkko@kernel.org>
 <sashiko-outbox-266143@kernel.org>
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
In-Reply-To: <sashiko-outbox-266143@kernel.org>

On Sun, Dec 13, 2026 at 12:43:42AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] tpm: removing CONFIG_TCG_TPM2_HMAC silently disables
>   integrity on upgrade

I can relax this change with default opt-out in this case, if wanted.

I don't know.

Br, Jarkko
