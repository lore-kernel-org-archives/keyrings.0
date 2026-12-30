Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798666955;
	b=J6RspEM8xmBnimeizhomnZTsWRjDrpvcoiTCUWw9UJ5u0uZ6/xQa5qGOSHW3l1dE69Bo
	 YMk2NjoQ4uV46QwwBb83rTNvOQA740yQZIGo1RASMqDcHc4ttrGmA4VnOEx2GBqGbuDdG
	 OP+TvfA4j4dYHy1BaParVtP6OCVqsnn/wsPSt3L0/CamXxpf8RZsYdRNgJSsmjC6sK0yR
	 6hFx7Wv5NZFLiahdLIpoo0yRxIk3yCx96P9tJ2FkBVUb7LpO4yQ/7LFdFQKaeg1GYEjWL
	 aKxUVcK0CSVHTG2s8DWQigvhS0hCQkwcPyCvbrCigG4vjoYmJ73T7m+MMbDcSuYvbpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798666955;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=BhU3JqdGLFn8jb4t4NU8kcmX1/ekMCxiAq6MOD1A28s=;
	b=f2urNK3G50xrvAP9aC1bqKjavbm2vdFC5Etlr/0j0cj8xL5Vc/KX3B3YZgvJz49uQ1+o
	 L8uPFmQq0bOgif7TniMJoAiZXl/fy+WnFqjkQJU3T/OUXpd5zmmey8BYbEfcXYeYUr+Jk
	 yPlxvTEFjxuM2GiBdN9TrInp04x3aTYiWtQlrY/UaomURWETZFvNNTWeH8QPyxZoXRgWU
	 6SvtK7xOYL4D2pZOiHv8UUkWd0jMUxRv0Y2kTAfwPaNu+8JBqiTXVLEtU0VbYbKS8Zaf4
	 Of1wTF+ZhF0BJk2qusJmVIrtQghNsmKarj9S4rIO5nUl4gaY9TTqSn9Jm8yOdMSdFAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GESnfZwS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 3BEBC606A31F;
	Wed, 30 Dec 2026 21:42:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GESnfZwS
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 5227D1F000DB;
	Wed, 30 Dec 2026 21:42:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798666954;
	bh=BhU3JqdGLFn8jb4t4NU8kcmX1/ekMCxiAq6MOD1A28s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GESnfZwSsaKBB5emN+AGC4zkcWN2qn5WuUxFMFeYt66gK6s4kmS4iQ4SeRP27Vu6q
	 paydRzVsiC+6S7fhONTarALmF9Y5J/IXso1reSAHOqT/780r/lnVcQZcJ/GYZ4qeih
	 D3kYjNYsuWO3sVi8nn8OMfe1sGRM3mo2oHUxYbBpS5jeY8aX0Dz0AhivZZvp4mybG4
	 Y2fJUWbN3XmDcw7+S7w+aGiQaU5VbRUDtmET/fSdpYEFhzFz3XMWyAYkj2Oo4yRjEA
	 qmetQYmxHKPfTjjT1PSyJ6QGPWT06nR8g2DZUgjSPQvkNm52rLScJAO1Sbfco7ZNwk
	 V/bnfXaI+NjHw==
Date: Wed, 30 Dec 2026 23:42:31 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Lee Seong Hyeon <ihopenre@gmail.com>
Cc: dhowells@redhat.com, paul@paul-moore.com, jmorris@namei.org,
	serge@hallyn.com, keyrings@vger.kernel.org,
	linux-security-module@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 1/2] KEYS: limit the number of links a nested keyring
 search looks at
Message-ID: <azV6x-z0yX6v_B6e@kernel.org>
References: <20261230131743.1916-1-ihopenre@gmail.com>
 <20261230131743.1916-2-ihopenre@gmail.com>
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
In-Reply-To: <20261230131743.1916-2-ihopenre@gmail.com>

On Wed, Dec 30, 2026 at 08:17:42PM +0700, Lee Seong Hyeon wrote:
> search_keyring_tree() limits how deep a search goes, but not how much work
> it does. A keyring that is linked from several parents is searched again
> through each of them, so the work can grow exponentially with the depth.
> The search runs under rcu_read_lock() and does not check for signals.
> 
> An unprivileged user can build such a tree within the default key quota.
> On 7.4.0+ in a VM with 2 vCPUs, a single request_key() call then ran for
> about 25 s and triggered an RCU stall warning. The task ignored SIGKILL,
> and another task bound to the same CPU did not run until the search ended.
> 
> Count the links that the search looks at and fail it with -ELOOP after
> 2^18 of them. Count links to revoked keyrings and to keyrings without
> search permission as well, and all keys in a keyring if the key type needs
> an iterative search. Skipping those is cheap, but it can be repeated just
> as often.
> 
> Let all keyrings searched by one search_process_keyrings_rcu() call share
> the limit. Report -ELOOP from there even if another keyring was searched
> without finding a match. Otherwise request_key() would treat the key as
> missing and go on to construct a new one.
> 
> keyring_detect_cycle() uses the same search, so linking a keyring whose
> own tree exceeds the limit now fails with -ELOOP. In a tree over the
> limit, a key may not be found even though it is linked. Reaching 2^18
> links without linking keyrings repeatedly takes far more keys than the
> default quota of 200 allows a non-root user.
> 
> With this change the call above returns -ELOOP within 10 ms.
> 
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Seong Hyeon <ihopenre@gmail.com>

The underlying problem is that we traverse a DAG as a tree.

I don't see how this addresses the problem of repeated searches.

Br, Jarkko
