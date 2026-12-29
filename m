Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798559373;
	b=EIKvAX5flPtLMYb0TcG0JghIxH2YSyo8VjJc5rkifDFFD0OKwxRwxQN7GngBWiGejs1r
	 4bJ18DwcwrtpLpwFr2ROLglkvK+poiDSMKRrmYD8g9BkgXd/FCc5dfTLkqY016t4ViaAs
	 7V+aJ1vT9xFNsMxboPULwsZ8pCkX0udh8zPOIXis8Yp5o7/YuryJDchPDgnlmzzeGfrt7
	 hhfMOvkWkyxuCNB3LA2jx/Wl9znB1GlKjxCKiSS1hXfTxoYNxV+wB2zPH7tSyikhqTHj9
	 3TQGdFjZggxIm/DH9sNf5jaRzlXUGZWznRL+xPcDJQU3cy82pZ1n9Dtwi8Ui9RNQV0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798559373;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=vyAOEuLpNPOophIRQCa6hy6zXyev55mrOre/JmQyyBM=;
	b=Yr1eHaBRxbKz5mYFb/ljA5OVGf0uEWmJGAbryp01jwuH6iUvubF8yXzOTz4YhGwm/cPb
	 MFDgS/6pjVfgsia1a8Q5qDcmwzqvFNVAhwxU8N6YIMecEsQQ5tkmJBVXi6gEWxoYKkucX
	 zA44U9K/w2I6Tp2A5q1EviZLMCkkEiEv7tcKJy7tNA7Kn4n56Tqc3COkrO9XAQ9UL9PE5
	 wzjuQGoy1cKf662Li828O/MnkhC71zUW+aaOVd0mHMF0Q+Il9o7yDAEIOg7JC3V5EFi0q
	 FRr6BmLQh5O3d/kyQljz3WWZ3qagfe2PuAE4D26Pivi89rEcMx4QIFEm2q12ODhb/5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F+3wL4vq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 6738A606A31F;
	Tue, 29 Dec 2026 15:49:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F+3wL4vq
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id A71BE1F000D9;
	Tue, 29 Dec 2026 15:49:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798559373;
	bh=vyAOEuLpNPOophIRQCa6hy6zXyev55mrOre/JmQyyBM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=F+3wL4vqqyB9OB5cEVXOOU746Xg8Ys4eoAlQYZJh0N0lHBlVlYzyeTNuyI5JeoMcn
	 kjupL3uoJsEimhWkRzOehoUj5vsbeZqgpEAJGGJUDfFt0BP3Bw8nL3HixnlEPcMJO3
	 e6iLM8fTtq1Fx44XB+KCtcj6AuR4R7/8XCw+VWdMQ9kloYvnyR+k/wQyree2/lkxvG
	 GBly0WrY8hR5SKS15k8BHQmUsqw/BmMi5V2G/CTt+lCCbntwMykGOYfze3RB0rxcQy
	 /TA2I5dd2qn/oQblmaOXNx55VFIX4yo49fyBUWxwZYvRB8pu7WEPK/oPD5fMF5pO/z
	 7Rde6r7GjgE0A==
Date: Tue, 29 Dec 2026 17:49:29 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Hsiu-Chi Tsai <hctsai1006@cs.nycu.edu.tw>
Cc: dhowells@redhat.com, corbet@lwn.net, skhan@linuxfoundation.org,
	rdunlap@infradead.org, keyrings@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
	hctsai@linux.com
Subject: Re: [PATCH v2] Documentation: keys: fix quota description for
 process and thread keyrings
Message-ID: <azPWiYzQj1f3UawG@kernel.org>
References: <20261228231420.1992325-1-hctsai1006@cs.nycu.edu.tw>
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
In-Reply-To: <20261228231420.1992325-1-hctsai1006@cs.nycu.edu.tw>

On Tue, Dec 29, 2026 at 07:14:20AM +0800, Hsiu-Chi Tsai wrote:
> From: Hsiu-Chi Tsai <hctsai@linux.com>
> 
> The kernel allocates process and thread keyrings with
> KEY_ALLOC_QUOTA_OVERRUN, so key_alloc() skips the limit checks
> but still updates qnkeys and qnbytes.
> 
> Fixes: 7e047ef5fe2d ("[PATCH] keys: sort out key quota system")
> Signed-off-by: Hsiu-Chi Tsai <hctsai@linux.com>
> ---
> Changes in v2:
> - Shorten the commit message and reword the quota paragraph.
> 
> v1: https://lore.kernel.org/all/20261228200249.1455524-1-hctsai1006@cs.nycu.edu.tw/
> 
>  Documentation/security/keys/core.rst | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/Documentation/security/keys/core.rst b/Documentation/security/keys/core.rst
> index a60b2f7..305c76b 100644
> --- a/Documentation/security/keys/core.rst
> +++ b/Documentation/security/keys/core.rst
> @@ -179,8 +179,8 @@ The key service provides a number of features besides keys:
>       files.  The root user may also alter the quota limits through sysctl files
>       (see the section "New procfs files").
>  
> -     Process-specific and thread-specific keyrings are not counted towards a
> -     user's quota.
> +     Process-specific and thread-specific keyrings count towards both
> +     quotas.  The kernel does not enforce either limit when allocating them.

This is so much better, thank you.

I.e., I get it now.

>  
>       If a system call that modifies a key or keyring in some way would put the
>       user over quota, the operation is refused and error EDQUOT is returned.
> 
> base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
> -- 
> 2.53.0
> 


Reviewed-by: Jarkko Sakkinen <jarkko@kernel.org>

Br, Jarkko
