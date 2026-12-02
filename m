Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796234666;
	b=BC+BM6R+59pAFM7l0a9lMMQlhZ52CvVDp/iPoJf4rqobaZ5jLrP98gL6YaVKeHu91sJa
	 y/Hlopp9XpCnn8DDSb2he9+Usfo3qwgkDiy5yJZ+c0IX8FdsXoIB/JdPx/pZ6qrj1rBw3
	 clPkHEm3g3dnOSe289IoRozkOtrvjWHCfGNfpaiI8oNYZ1Wgj6drmL+lUTBemz/iGhSi7
	 t3SVECc3gt6u3sH0duLOrLHBKEUO03HrchZW6n2NkADzHlMqzBb1NmqWprTNZ3juUpHmE
	 SCNj/+CuiQlkh+/2vPIpU7uq6RO/ZrEJ6a+Tw6v3RYP22GdAO4L0RSjkHZjD+umbXww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796234666;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=mzfqW3MZnSghReH9ZJgpKr2KbZm6ksElhnXk/8+W1WQ=;
	b=B/fAEhBVcBSapdM3VLXaojP0yr+NguDJUGjKIhnBeV3ODZV915Z3jIGpWCwRkO8vuAJz
	 mxVUv4J3diWr1rA7Nx6R0zyIv8EdoAE+6BgEGkzWT0g5GCd/EMm0UIc07C+ragb/Y7tK3
	 Rglpap5K1sn7KzQ4Um4CJ6VK6qLKfxjWIfxrLiY+hbFg2H8EdFBNakGV/Xjsb0nGOd3rq
	 3Q67kunKhzhKEZMgYAEERcy6TI7qj0JlWxZyoLhdBTsxkKli4Wicp4+o7x1kAypzleOIn
	 khHw3omAzxYOJZ1kjxLlqFl/Sm3qCHJakSgW76fval4TqNXW1yQ+KcVn47g6LBL41Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MoLuCXXO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 280FD606A322;
	Wed,  2 Dec 2026 18:04:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MoLuCXXO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 028F71F000C1;
	Wed,  2 Dec 2026 18:04:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796234666;
	bh=mzfqW3MZnSghReH9ZJgpKr2KbZm6ksElhnXk/8+W1WQ=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=MoLuCXXOkNEcLjwnouUUQOa5bfAC9GW/FgwVbbYtunoO7kiDoYfDNTCwP36N8gYXB
	 rC3KsQpTh/C4SiXDz5gdH63qwuu1p8Xn2Mip9So7UvDsztOt5uyXC9y0HduEgzuPM/
	 dSzm+Qli1bAUpzHVmB8jVDliGPqfgKvUgqGWC3tAJ9R82MHl51B92P6iqacC7X7fYZ
	 otPtb3e/a/xlWCHUQ4ucOX9IuH3PHlzHVkSRW9Z9X9M9D1BytpSfWhhmRHKywOK6mS
	 ocE850H1w0bsCOOv4YcnT+JjoNYe12juA4n5zqlxw4RWwol5QXKF8DCwq8QHJ2hmn4
	 VS2alORtVA5XA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id EBB133808236;
	Wed,  2 Dec 2026 18:04:25 +0000 (UTC)
Subject: Re: [GIT PULL] KEYS: changes for v7.4-rc6
From: pr-tracker-bot@kernel.org
In-Reply-To: <aw-gkqV7KjfxbXNx@kernel.org>
References: <aw-gkqV7KjfxbXNx@kernel.org>
X-PR-Tracked-List-Id: <keyrings.vger.kernel.org>
X-PR-Tracked-Message-Id: <aw-gkqV7KjfxbXNx@kernel.org>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/jarkko/linux-tpmdd.git tags/keys-v7.4-rc6
X-PR-Tracked-Commit-Id: fd7e96c6c90bb18c9b23f2bbfbbde4d89ac6d88a
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 305f5f74b6933d33fdefc217c4b9a8021098b515
Message-Id: <179623466447.2105562.6936515460974054130.pr-tracker-bot@kernel.org>
Date: Wed, 02 Dec 2026 18:04:24 +0000
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, David Howells <dhowells@redhat.com>, Herbert Xu <herbert@gondor.apana.org.au>, "David S. Miller" <davem@davemloft.net>, James Bottomley <James.Bottomley@hansenpartnership.com>, Mimi Zohar <zohar@linux.ibm.com>, Eric Biggers <ebiggers@kernel.org>, keyrings@vger.kernel.org, linux-integrity@vger.kernel.org, linux-security-module@vger.kernel.org
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Wed, 2 Dec 2026 06:37:38 +0200:

> git://git.kernel.org/pub/scm/linux/kernel/git/jarkko/linux-tpmdd.git tags/keys-v7.4-rc6

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/305f5f74b6933d33fdefc217c4b9a8021098b515

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
