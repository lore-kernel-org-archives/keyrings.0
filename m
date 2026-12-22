Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962423;
	b=gTUB9wR7GypQgJVlqzmaiAjppyNP8cCpz33rG5GZBpN0DBpMoUTk+aWCg7Ujug4EBRZl
	 aRlCiGW9eg6hB0CsvoURZG9mnh0oeru3Zxirw3ubY8tv0eiBJJKMX8ITKvnH3ay5TEDeS
	 X4EXIWWk9SmuEf/yLXKeC9r8e5/4+1FZmz+3W+fAbJ62VNcE7ih6yJOU7ks4Xdm5HckCW
	 DCfuhLcfY5SGIFIQg9IuUyODdwXj2LcuTNdu05FD+qm8v1AsUpWzoQgR+xa/JoikH9CYR
	 fQkoYA8Poew+pgVOo0ZvISKpPbluLrTWUaD9dkxT/RGcPueAJ0hNDwfnoKqRkCPvCzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962423;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=86xebGGnU4knHoI24oZH7EG0oAttir2GUMcoN8zZXOQ=;
	b=HFBVRT5rLrRJIktQs2bUJCTvwnpZjSIqqrTFz7YmLIailxrfGNWqKGtBfbzye2IQZzJd
	 LZSSeNaO2xuYEMPiA9t4i6l/q9xBH7a2HSzoUAEr3G99AzKo7NqN9Ee8YqFxdDUcB4izn
	 CaKI1R8BvBdve6oFmvW3b9Xpo0xda6DcS1fsQ0oxO7vUEyeBM8Ya5JKZUqdcMwphznvg7
	 9Yn4KQBMc6X4pGiX/dxMAFJ1Mop6chofJ5Jx8KYtM0KXlFhf7GMHOVP7K/S8NUeFYhJc4
	 rtlZhdqqZRUhPQPgJvJA9KfGRyKn0uDgKTJyTWsQ7MqcEsCAXMROWdLGCTdLJiVk8RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VytPotFA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63E64606A696;
	Tue, 22 Dec 2026 18:00:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VytPotFA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E60E1F000D9;
	Tue, 22 Dec 2026 18:00:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797962423;
	bh=86xebGGnU4knHoI24oZH7EG0oAttir2GUMcoN8zZXOQ=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=VytPotFApgm6ieS09NtxZPwRvjWPchTwpTS8eW25OIcHzn+bS7IRcZ7ZPsL/hYAaH
	 kTKVau+M4iRjTYM7wWqVu8x8OAFqpyxgqEJaekYCtIm2HZq3yTdZfKaGhKSPyp6SNm
	 JtGo9THsPJ9LN7Lv7TuAPDAmRMJRWhmXprc5sWDPKdOgdhnIjsxBckPrjTxHNVvsbd
	 4L6pr5E5+530QgZ/poD2AHrYVfJKVKfpRD7IuLC6V4Q6sF1QFLeQP2z2gC+owSih7k
	 beNliM93gNH/M04VyRxvEK+4qO9DjKCOfMPFy6H8I92l5vZoIqgqBhOSltoOaIOZm6
	 hkgP9VfJPad0w==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32ADE3808236;
	Tue, 22 Dec 2026 18:00:23 +0000 (UTC)
Subject: Re: [GIT PULL] KEYS: changes for v7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <axoI7TZWv5_FeiV2@kernel.org>
References: <axoI7TZWv5_FeiV2@kernel.org>
X-PR-Tracked-List-Id: <linux-security-module.vger.kernel.org>
X-PR-Tracked-Message-Id: <axoI7TZWv5_FeiV2@kernel.org>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/jarkko/linux-tpmdd.git tags/keys-v7.5
X-PR-Tracked-Commit-Id: f2ca43e063d16dab1487ac5405476b026d672de3
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 1658ded9085e8c873809066801a855fad5c18f35
Message-Id: <179796242173.1050280.1446278276547898251.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 18:00:21 +0000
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

The pull request you sent on Thu, 10 Dec 2026 04:05:33 +0200:

> git://git.kernel.org/pub/scm/linux/kernel/git/jarkko/linux-tpmdd.git tags/keys-v7.5

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/1658ded9085e8c873809066801a855fad5c18f35

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
