Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798726254;
	b=XK2aRLVJTa9BFl6vVbLkyrdTfWb/mo31SZZZXVLPULNFvTgRl8mIRrlnP/KKj+i1rnrr
	 UEY06AVbkQ5ZyazZ8xA/FBtKXsFDqVytV8x74xOUmkTdR1Kjx/L2BZI80KYsizfUighNy
	 tPbuvChChLnMy2jpYEbMFE1Xm5XYG/Bcaj5hQ/NVXn4dt96VpWSYTsS2WSc69D2Hc/2B1
	 hq0+q8WRtFUNSTp8lxoqQWLqK7PNHah7ZlCaoQV2Kf7wA7jbcyTk2l7/gUSVohoj6TgnZ
	 KYQmFGNtQrUdWqIFxnvJUKM/zlAZaGEw8KypKLpFt09M5jKROuBRdejUjSJMs2hN99Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798726254;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=cnz5l5TgNkD10zx+xmy5QhOj42rDBI8HlZW/hUCc/1I=;
	b=jVT0fhfA/EaH9PaU0dUJ0S395UGxY+ujEWlMLtIE9+B/z98Xmzsrh4AciCe49AMrl2LY
	 9kqEuACLZ81uiRj7AiCwNkwq+tN4K9gBjUzqQQIG5veF0HUb3ypjmBCeTFMyEiimJel0o
	 WAlvmYBySNh3ashgcRpYNQWYacHg9/GIEsCpJQYIF8151yPZcW+qzYMTzEXnWIZAPoMX0
	 4zI0Sf/qakIWsn9uevr5YUruIgxmhg+CtrA7EWRS2oeLeQXv9Uu5Jdwd+/w9Ay9Otx2Vc
	 NAB3JYrxVK0yGD+/GrLkSlkkYLO/D6I2V1BpPhJ9COqHCI7pvctyLmDqGXpNY0Srcxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cN7ByXYT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 32CA9606A31F;
	Thu, 31 Dec 2026 14:10:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cN7ByXYT
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 6C96F1F000DA;
	Thu, 31 Dec 2026 14:10:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798726254;
	bh=cnz5l5TgNkD10zx+xmy5QhOj42rDBI8HlZW/hUCc/1I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=cN7ByXYTdj8nSP7rTx36Plex91LUv8L9Exi7cO281MjQ8RzP7OA99qibCLPCuHY+1
	 0q2MXfCzCne+p+aYGfiOfSYLbo/DqPAJnTpmyqCUMstRrWg1CjP0hMtyxxtiU9ZEtq
	 bd/23imJ11rO08RLKFQp3pXeZKi9LM7LtHJ6uAPHuxE8e9o3xmAGuWJtXEqHL3Xg+1
	 kfL5HVKiGwxPEZl/ozUoztpsaN06NQBC7koZL+UmveQt5V35IDLaSOAHiK2ZLCFijV
	 6K8Y/+RGnOu0m2CKH2Jk/ccKHyD+sRG3BIA21Jk4gkVTiEpByxsJkHYxoXdkfzx1Eh
	 471AGcYImfbww==
Date: Thu, 31 Dec 2026 16:10:50 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: =?utf-8?B?7J207ISx7ZiE?= <ihopenre@gmail.com>
Cc: keyrings@vger.kernel.org, linux-security-module@vger.kernel.org,
	dhowells@redhat.com, jmorris@namei.org, paul@paul-moore.com,
	serge@hallyn.com
Subject: Re: [PATCH 0/2] KEYS: Cache subtree visits
Message-ID: <azZiat2HAIy7ooAH@kernel.org>
References: <20261231031959.943157-1-jarkko@kernel.org>
 <CANTrAmzqwFTH9EMT0pQunHASaFEcPVqd5pdtxku6hMzR0Sfxxw@mail.gmail.com>
 <azZfWV4PfzEKQqZT@kernel.org>
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <azZfWV4PfzEKQqZT@kernel.org>

On Thu, Dec 31, 2026 at 03:57:49PM +0200, Jarkko Sakkinen wrote:
> On Thu, Dec 31, 2026 at 08:16:15PM +0700, 이성현 wrote:
> > Hi Jarkko,
> > 
> > I agree that a reproducer does not prove a fix, and caching is better
> > than my limit. Please take this series instead of mine.
> > 
> > I tested it on top of ec4bfec84a86. The stall is gone, and searches in
> > 40 random keyring graphs gave the same results as without the patches.
> > KASAN, PROVE_LOCKING and PROVE_RCU reported nothing.
> > 
> > I found two problems:
> > 
> > 1) Patch 2 holds the RCU read lock for the whole read, so the xarray
> > nodes freed after each search pile up. With 4000 keys that the
> > readers may not view, three unprivileged readers took slab from 4 MB
> > to 1.2 GB. A VM with 512 MB hit the OOM killer. Dropping the RCU read
> > lock in proc_keys_next() kept the peak at 65 MB:
> > 
> > rcu_read_unlock();
> > cond_resched();
> > rcu_read_lock();
> > 
> > 2) With patch 1, a key rejected with ENOMEM in the thread keyring hides
> > a valid key with the same name in the session keyring. Without the
> > patch the valid key is found.
> > 
> > An AI assistant helped with the tests. I can test a v2.
> 
> I did not spend too much time on this. I just, instead of yelling wanted
> to prove my point, which is that reproducer does not equal to a bug fix.
> 
> If it did, then a kernel patch that changed kernel to an idle loop would
> formally fix all the bugs entirely. And if you write a novel about this
> particular bug, it only shows that you have really went in-depth
> understanding the root cause of the bug.
> 
> Take a few days of time, and revisit the bug a few times. I'd any day
> ack patch that is sent week or two later, rather than some rushed in
> garbage. There's no any speed run going on over here.
> 
> Since you apparently want to contribute, you can address the issues if
> you want and use co-developed-by:
> 
> https://docs.kernel.org/process/submitting-patches.html#when-to-use-acked-by-cc-and-co-developed-by
> 
> So feel free, fill the tags correctly and leave out AI remarks.
 
I.e., v2 from this with the fixes.

I had no other means to explain what I mean than write some draft
patches, so this why this happened.

Br, Jarkko
