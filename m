Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798594583;
	b=h4qanNOxFWwk0Ry/wGwuAegd5yC295Es2lhVIHA8ZHqp29MVJzdxwDGmOXmdVndoLa++
	 Lnb3vhCtQqcR51avwoSloETMJkiA/QInPnYoNLmlR/LyoD4vqtoUzRM7WR1jTSJUQ84mM
	 KiOZhlbOYuSAB4D42Fnp2jAJZvG0NUsBdtLk9x78iN5oFR5XheYLo81O503mLe5g/do3+
	 2m/wIPr378I5uvMwBtI2lPvlCugQah8vgTWhNFINhlVVp3VbTh6Q6feu+vmlHKhDz+Q6u
	 4jza1StBve0eb5QFWCd8yHDo893R3leSWKSPxc6CLyp0GCvFeX/Ups67ZpzcDVIPeFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798594583;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=YXVsbpPdP3ttlkf6A6zx0JfapNaD79u7MGHxIjdzZXM=;
	b=4aM9bydwDc6SGh7nsvYpnnVocdjCEbhk1Fsasfmfvsmg6dzMSyOFzpksPTVpQNKJbCcs
	 mhjCJ38HRyruAWt0meYKxD/s8vT45ghijA1Lnl85DqgfbWvj0Ayw+ac0ceZEB/11vFzTw
	 V1Oufc7k7PTcEZpNAlqXkYjtdsWcgs8gHfm2/afocylZLDevOVz+fzdTRXDpYeAIJhr49
	 Y71GM9IX6iYaju/Pg8izVG7H0q+D67eT616LQ7jwxzC49Cc9aVXEQ61Eavb72TMx4A5CY
	 8X2ZzY5LpFbCZ5Gek9Tq9OWTCX4VvsRfZ/N13VZoaZtWZXN7qcLBM1mxKZ97B6NmpkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cCXiRHWT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id A105F606A31F;
	Wed, 30 Dec 2026 01:36:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cCXiRHWT
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 92AE61F000DA;
	Wed, 30 Dec 2026 01:36:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798594583;
	bh=YXVsbpPdP3ttlkf6A6zx0JfapNaD79u7MGHxIjdzZXM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=cCXiRHWTwblVsRAoIL0nSyBOjtLDbNKemV6uxYvKgLL+FdUcDEwjdviz0QubStPS6
	 iq8FV7d82XpYcAbSB6FMJIWgzH69RZX/WscyKTOt/XxqGr5015VvW0bLOePNtrvcXg
	 t4voo4EMVQDrqQt1BbExStsm+2JFQQTTybT25Lx+gCObs4Kh5KFl7QDMaxakvlkEEA
	 t66nKlT3PiOngl08z3r1YygKfA04a2n6DSBl1VqrE12oSwfbGwK8GqkPHBOuq0+EsX
	 SPtk85BSzh+2EhXsvXokIBjXxsKDS7hC6xPu/axIBq4vagOex4YjOi50l44cRn2HxV
	 MNPpZ3sSJZw+w==
Date: Wed, 30 Dec 2026 03:36:19 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Hsiu-Chi Tsai <hctsai1006@cs.nycu.edu.tw>
Cc: dhowells@redhat.com, corbet@lwn.net, skhan@linuxfoundation.org,
	rdunlap@infradead.org, keyrings@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
	hctsai@linux.com
Subject: Re: [PATCH v2] Documentation: keys: fix quota description for
 process and thread keyrings
Message-ID: <azRgE2OLhYyut6c0@kernel.org>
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
>  
>       If a system call that modifies a key or keyring in some way would put the
>       user over quota, the operation is refused and error EDQUOT is returned.
> 
> base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
> -- 
> 2.53.0
> 

Applied. Thank you.

Reviewed-by: Jarkko Sakkinen <jarkko@kernel.org>

Br, Jarkko
