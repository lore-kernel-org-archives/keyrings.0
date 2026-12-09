Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796793643;
	b=csj48MllnvEOtMvWJZjmgO7Ns1tWc1Uz0VXfzZbjF4jJmfhx6JnQB4ie7gX3Bi3/xypv
	 blxNv41EeNjO25AptP3ubdnKwPtq2lk8hWUZYE18onJhfiQrp83S2oObKBXPBD8VudbFM
	 nn3L1wVDa0a91uKw4zfjsj6rw1Ud8iOiTWYBJtlt/Tik2rdvaCxlWkgDHr3BZMhFKh/ot
	 QlPdSzxKqQDfHtTqPUR2OZR22DPGknq6WiIffHc0V8R324yKAdK427C/u0TQIJvlccIXy
	 rkcxeRikZussaxMIU2TnTt3IXuMGtLAqYUnlDpmDt8+tpig8iIaBVLUW4cHd9DMFMmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796793643;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=quBh8rnX2cpqWphyuiUw0iF2ce5KZIiWGzqSX5dTe+o=;
	b=RxKOcHdJ8JWK/Qz+7YgiTu0sbkv8mUaqGqtwjUWQ+cXmND7HMN8Kfy2EUiyJvl+6piZD
	 +bFAvurRLZ73gs9hWvYHbI5iJstDNbvgIaBNHofMb/0Ob23mhsmFraRXzz3D5HysCueLn
	 GuBfpL5btbDxTbPDmRXSEdeW7Z9jzPCBFtzS2JxOZ0mYZBqB19djMqD2Ei70TZbccbyGH
	 Kmy59l/9kJW9efnbkA4zeZjIE/M5zNDfaJN5F65rjVed6f/9dj6uerTrC9kipSFrF1NcT
	 /MoQbla7pMeyz9iBiq5B8dy3ivt5ot2jzdwhtMzACyQw06CjtYdI3i9viJpSCcYYeCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bzI+YLah;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B72F606A6AF;
	Wed,  9 Dec 2026 05:20:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bzI+YLah
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63C5D1F00936;
	Wed,  9 Dec 2026 05:20:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796793643;
	bh=quBh8rnX2cpqWphyuiUw0iF2ce5KZIiWGzqSX5dTe+o=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=bzI+YLahQ+Ej2PTiclcweGEEDLsk+0EZuE+jhU2TX7xoArgyrD30Jn3aAXaOQC32D
	 v5QTbNZBrsaq27VzGv8H0yCl0pKhOkwdqw6TZKiWhCkowGhdIO3pngUtMtK+5qAIzF
	 lTCrdHBsZe0eiTpOPEc9b3Ncf6SickmtDyTW7ZNyDY5OhlmlfbXG8c4b3sCAC8wbAA
	 kZsQrLy5V4CvEKI2TTGekFLi3D7dI+fLLKUxweDztAT1K66KIeIU+sZg8/tj8u4xtW
	 2Tg/Z+wEIYC+AgAsddVyhg5K4RODx1+pKV/kLdH0HaB1vG+2TCIToH8Cj04Bhu948u
	 vm0kh70kqWxGw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59B5D3808236;
	Wed,  9 Dec 2026 05:20:43 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net] keys, dns: Limit the payload dump in
 dns_resolver_preparse()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179679364189.1636849.14597177507992215514.git-patchwork-notify@kernel.org>
Date: Wed, 09 Dec 2026 05:20:41 +0000
References: <20261202123156.764901-1-x-professor@outlook.com>
In-Reply-To: <20261202123156.764901-1-x-professor@outlook.com>
To: Yingjie Wang <x-professor@outlook.com>
Cc: dhowells@redhat.com, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, jarkko@kernel.org,
 keyrings@vger.kernel.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed, 2 Dec 2026 12:31:59 +0000 you wrote:
> With the dns_resolver "debug" module parameter set,
> dns_resolver_preparse() prints the whole key payload, using datalen as
> the "%*.*s" precision.  add_key() accepts payloads of up to 1MiB - 1
> bytes, but vsnprintf() limits the precision to 32767, so a larger
> payload hits:
> 
>   precision 32768 too large
>   WARNING: lib/vsprintf.c:2659 at vsnprintf+0x1019/0x12a0, CPU#0: repro/284
> 
> [...]

Here is the summary with links:
  - [net] keys, dns: Limit the payload dump in dns_resolver_preparse()
    https://git.kernel.org/netdev/net-next/c/72b2808b4db9

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


