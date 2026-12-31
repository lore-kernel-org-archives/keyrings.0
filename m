Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798725469;
	b=fzC1+g7j7/f75RenY76rcz92NEKwDWPn0mVyi7qe2y90YGCTLRsBubbCKoILLjpXH6l7
	 /pwhrROxlpRHW6vLBZ7/UV4/CYawYs+E1Tu+VjRDIjWhulkf+nIAC4UIG8HTUFUSLi3qw
	 5gzgLe89ewq3tfkcXMB2kAJDNCyQHHz5rAYdApV59caGOLW/5K1wMV4YKu1HR1Z4ZIHNQ
	 CXMNKYOVW4XTQx2+sfIjWXHM8UUeIZrrp9SW1Ux7LmjRZdCoY2/q0IPdAdbvDftQv8/lB
	 NUWT1SH+7l9wpjGyIg5VIg3L0Tm4LY9X22LOqGyb8mti+TiBQkD+cUHAuChLASnZD7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798725469;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=GliGqwYBmBpXHeTSSdKoUMQ49QURunpto0t2RSb4ORI=;
	b=VBLk5VfBHzy+/FEmBl/IwYg1CwirqSxvOcM6KsjbLQpawBC22MYh6tdkyugkDbDvPU5A
	 tE4gsGs2LnsYD69JOo1yz8+nD8jeiYt28hZ80jw3zchVPa2vZLwdcoRye+oIyC7xbdar5
	 8kK39ONU6omNI3LSDOZYZGtdCMyb8hyn8Ecxpr6/uBJaN5za3/ipolRC8r9yKfzNrtGlx
	 8uQYWUM0La6tuJEjmcjq/5PjXFVjfzzmOZxxK2ygM8/q8KPoVAfjDsxE9bDzl/Wb4AY4f
	 IlGziisOXfEDnvMddkgGT34TY7sZy9a389mb9K9LXjy1aTYpPqANlCUefYxLb3+39XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LbuIlwRd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id DC748606A31F;
	Thu, 31 Dec 2026 13:57:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LbuIlwRd
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id EBAB91F000DA;
	Thu, 31 Dec 2026 13:57:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798725469;
	bh=GliGqwYBmBpXHeTSSdKoUMQ49QURunpto0t2RSb4ORI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LbuIlwRdDX8P2Rnb9XiQmdlGaLN2ZbQlYxa+Fwp/Td6ZLgQRjQ0Z8J2tKTKNZZdJE
	 wExlAABeQsaVWCH32HXWrwSXuKR5ILiBI2vut39zcYGlxStQiSorOYwyUuxyfZeO13
	 AmP+SlsRAEePViqn+3CLQ2OTZTf6ToUO3/4SkWUpCfRgh4Vb0LFGvfi0h0AhkBvALU
	 5FZsIwM5ERtHhapuS98ZA2Fkv1lnUvvEf5RbdtQCHYMffs+bLaV/61nzpvOike1Z7c
	 n3LU4h5VVb0s42V5HNal1yCSxll48MzOgj5gGg1fiWdaIlKnFd6NsxZcWZJakfgU8i
	 rJ3YjsAydxBxw==
Date: Thu, 31 Dec 2026 15:57:45 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: =?utf-8?B?7J207ISx7ZiE?= <ihopenre@gmail.com>
Cc: keyrings@vger.kernel.org, linux-security-module@vger.kernel.org,
	dhowells@redhat.com, jmorris@namei.org, paul@paul-moore.com,
	serge@hallyn.com
Subject: Re: [PATCH 0/2] KEYS: Cache subtree visits
Message-ID: <azZfWV4PfzEKQqZT@kernel.org>
References: <20261231031959.943157-1-jarkko@kernel.org>
 <CANTrAmzqwFTH9EMT0pQunHASaFEcPVqd5pdtxku6hMzR0Sfxxw@mail.gmail.com>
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
In-Reply-To: <CANTrAmzqwFTH9EMT0pQunHASaFEcPVqd5pdtxku6hMzR0Sfxxw@mail.gmail.com>

On Thu, Dec 31, 2026 at 08:16:15PM +0700, 이성현 wrote:
> Hi Jarkko,
> 
> I agree that a reproducer does not prove a fix, and caching is better
> than my limit. Please take this series instead of mine.
> 
> I tested it on top of ec4bfec84a86. The stall is gone, and searches in
> 40 random keyring graphs gave the same results as without the patches.
> KASAN, PROVE_LOCKING and PROVE_RCU reported nothing.
> 
> I found two problems:
> 
> 1) Patch 2 holds the RCU read lock for the whole read, so the xarray
> nodes freed after each search pile up. With 4000 keys that the
> readers may not view, three unprivileged readers took slab from 4 MB
> to 1.2 GB. A VM with 512 MB hit the OOM killer. Dropping the RCU read
> lock in proc_keys_next() kept the peak at 65 MB:
> 
> rcu_read_unlock();
> cond_resched();
> rcu_read_lock();
> 
> 2) With patch 1, a key rejected with ENOMEM in the thread keyring hides
> a valid key with the same name in the session keyring. Without the
> patch the valid key is found.
> 
> An AI assistant helped with the tests. I can test a v2.

I did not spend too much time on this. I just, instead of yelling wanted
to prove my point, which is that reproducer does not equal to a bug fix.

If it did, then a kernel patch that changed kernel to an idle loop would
formally fix all the bugs entirely. And if you write a novel about this
particular bug, it only shows that you have really went in-depth
understanding the root cause of the bug.

Take a few days of time, and revisit the bug a few times. I'd any day
ack patch that is sent week or two later, rather than some rushed in
garbage. There's no any speed run going on over here.

Since you apparently want to contribute, you can address the issues if
you want and use co-developed-by:

https://docs.kernel.org/process/submitting-patches.html#when-to-use-acked-by-cc-and-co-developed-by

So feel free, fill the tags correctly and leave out AI remarks.

Br, Jarkko



