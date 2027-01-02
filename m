Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798892915;
	b=IhI05VwMswbqMrheyU4FfAbg8qywNc7zPfiGaT0IVgXjzNPMsONFmTUDeDnDkSXgvmcO
	 yq3pmlGfrnG5ZOCWJOPphOJfUn1BdcLVpyYPP032DedhOGVKu8vzN1ePdCDq8iF4S/UxQ
	 yjxtmNbwsnL//Tgixz7uOACcBketpT6Pxzll9T6Yw7PhUI/ADJrizdy2NBsHEZUhjNFGi
	 N50Eo+OXij1araj6QiUujwEsm8SJP5PmgfYpog1Z8BKQBp0fBmdV0OKTomM0uPbatYIQz
	 fFJvbLW/2Y6JwcdEGU2zcwQw4JyWLGcluTb2WMB0HRm+W7VMNTDliJlowy+TrCc12TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798892915;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Ezrw1UAbiQYTOZEZ0HsYrLnZ8tG9ymgXRB7Sg4kUG9U=;
	b=RtrT8nDHtcwVMipIOvu3f2n44Ozu/HMp98Cyzl9v9QO1WT0T4q5kx/E0qVPf5SgJiY8V
	 vHKqW9+HpliTONf0Jrpc8viK8hLHwLfElMs7/Av0UP/RXth7k12vxFZ1j7DVAQbpN4AGG
	 RcxdqAcRPjQiJ49cAjHPBVhEXE+AS6WYNy6WfejY2dgEYAodXeEeA+TeRPxX/jR3NZldv
	 cfV5pzXVjb9fkEAjSp5L3taEPtr6jBYI8PNObNgQ6TCuZJpM6tZr/yNuEVIoxu6FE7kx1
	 qlUhZq/FfSwNng+yPrIHNnqg3InusPXS2l1yBz+L147CJFH46uY6hZcDwDQ/eFAcNJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="O1GEv/gl";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id F2D65606A31F;
	Sat,  2 Jan 2027 12:28:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O1GEv/gl
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id C0F781F000CA;
	Sat,  2 Jan 2027 12:28:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798892914;
	bh=Ezrw1UAbiQYTOZEZ0HsYrLnZ8tG9ymgXRB7Sg4kUG9U=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=O1GEv/gl7n+ODR3OBsqw8Kv+lU36AtS2Datz923V4+cEGHjMCGSRp4/+JEvQvhC3T
	 XSQq/SAryy74iWU52bU4TNPl34DaUj2GhPyKzat1wO1LM8iaU06BvXSKGRCya5j+Rw
	 fHIyiEmzdmVHFWHHE0yz+G20YeDQvZq3c7FCLGRa0o4I/Yx+GbCmjcxB7zk6sYFgF3
	 9h7rVyZuDva4Q/66s96mHijLyAdDJ0sxQNJZoYU5knISi5c1xpJUP/r42XzviTxYTO
	 zp7epGIUVAgihwXiUrSycaMD8J1QWMNOmHTIZ7jljlWMuRsbx2gtRS09ghg8Fah2SU
	 wzHhx5jVQGM5g==
Date: Sat, 2 Jan 2027 14:28:30 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Guicai Ma <maguicai@kylinos.cn>
Cc: David Howells <dhowells@redhat.com>, James Morris <jmorris@namei.org>,
	Paul Moore <paul@paul-moore.com>,
	"Serge E . Hallyn" <serge@hallyn.com>, keyrings@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-security-module@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v11 03/15] KEYS: Run garbage collection on
 system_dfl_long_wq
Message-ID: <azjtboBR3hxGNKMw@kernel.org>
References: <20270102041823.1606873-1-jarkko@kernel.org>
 <20270102041823.1606873-4-jarkko@kernel.org>
 <20270102062621.1790637-1-maguicai@kylinos.cn>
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
In-Reply-To: <20270102062621.1790637-1-maguicai@kylinos.cn>

On Sat, Jan 02, 2027 at 01:26:21AM -0500, Guicai Ma wrote:
> On Sat, Jan 02, 2027 at 06:18:11 +0200, Jarkko Sakkinen wrote:
> > A key serial tree scan can occupy a per-CPU worker for seconds. Queue
> > the collector on the unbound workqueue for long-running work instead.
> 
> All five queue sites use the same workqueue, so the collector
> still can't run concurrently with itself.

True, thanks for the remark!

> 
> I tested patches 01-04 on top of 19ccdec18fd3 on arm64 KVM.
> Concurrent key expiry, unlink and invalidation ran without KASAN
> or lockdep warnings.
> 
> Reviewed-by: Guicai Ma <maguicai@kylinos.cn>
> Tested-by: Guicai Ma <maguicai@kylinos.cn>

Thank you.

I'll send update next week with your tags. This patch set is a 
"elephant in a glass store" type of entity so better not iterate
in rush.

Br, Jarkko
