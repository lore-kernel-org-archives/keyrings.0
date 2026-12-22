Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962597;
	b=mSVZIEAFOL4jFxjvecOBqI2NZUIkK2SncedRx5fvuVU9e+mrLO34/mITDA126HDs/Y/+
	 jcKKzjtqCIvBXxWrikq7aYAX6cQuiWXNPaKFLGaD6uLDSvsDhY2H6C0A1j+Iqer6QfHeW
	 /ssyNbunnpYJMVA0Pec1FtTlTAzg14RZU57jd8Lzwc7+jhIDwjtMG9zZcV/a/CecnCWRx
	 G/9/T7+fYKJu6pfNuncsyN/ZDToG4munm53dx1dHQ3UhIz4QORnxsQOEZY9mRsXCSyvcM
	 gbLhqF/xd9eQSP4WRzJFD7Y514Gud6t6Zd2sW2smmXuzw2YrD45mcBmcBCEovRsjMjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962597;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=EFPWNmWNtKPXOyx/yvCS51wb9xDkeYxtbq8mcDAzn7M=;
	b=mRfV+DflFvWSHpOF9Ww9k7qVbS3gpTIO7PW9H6KMze30aOQFqT9yz4N77GFUAl1A8Hxq
	 VRBp7B9G49/bWY5isAs6L+ssR/Vl58m2Gk9e7a/UvmitPOb91cF6jb5EUgHEhkIO6YNbY
	 nXWNqUdqt04278JmR2C0sck9qCq/UJ+GpCwYR1ZdcrWTPovXPzE+RWES9di8MVp3c2I1u
	 r2na4C5FyMReiWHKMKgOsP6X7vNElyevqUJRxxedZ9syHdxhdABiburkEV8jM/wPKEWxY
	 bJQAlcsxvzUtj0wLwqzYRFdVI/WIkFkddVEg7dxepYFF7fRrRrsA8spD3pWNXuQ3FAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YmQUJFAe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1AA9606A339;
	Tue, 22 Dec 2026 18:03:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YmQUJFAe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA8341F000DB;
	Tue, 22 Dec 2026 18:03:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797962596;
	bh=EFPWNmWNtKPXOyx/yvCS51wb9xDkeYxtbq8mcDAzn7M=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=YmQUJFAe5EzpHVAQBaT6XcOP/m6q/YiC6V9vJPAKd4H2+OcZ59LQPQ4/NlUpNRj0z
	 L3PIF9fVdm7CTmH6LW0ke3uGUlI/c/0TqWz6fPGVY6RhEB0r8gHtQti3tNICP4UxH5
	 9t/PmyYgTMP8inGRgJ+4qiYjjFXUXDU2w8CvBNRwdCEUudoGHMTekYGUZMP4DzbxXh
	 wjT1mHvHFwAY93oxsXkPUfFSBFQbm4tnwBUWnjPHEun0xewzKxcaKChWIZ1NJnKGnE
	 ymgQm5SYlMMO+SOkmDWftTFPMP74j1I6ZCd4zZDVLuIWyNO5P+JFOYjYqqjrQgQq0p
	 oyK7Fj6fqDOSQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id C0B243808236;
	Tue, 22 Dec 2026 18:03:16 +0000 (UTC)
Subject: Re: [GIT PULL] TPM DEVICE DRIVER changes for v7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <axoe4HwRKtPink-1@kernel.org>
References: <axoe4HwRKtPink-1@kernel.org>
X-PR-Tracked-List-Id: <keyrings.vger.kernel.org>
X-PR-Tracked-Message-Id: <axoe4HwRKtPink-1@kernel.org>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/jarkko/linux-tpmdd.git tags/tpm-v7.5
X-PR-Tracked-Commit-Id: 774f159e4cf14d775041371130d87c08c6fcbb5e
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 833be4f43dc4fbcfc42ff304fb4a6dfc86d6ffb4
Message-Id: <179796259566.1050280.17806093423915432875.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 18:03:15 +0000
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Peter Huewe <peterhuewe@gmx.de>, Jason Gunthorpe <jgg@ziepe.ca>, David Howells <dhowells@redhat.com>, keyrings@vger.kernel.org, linux-integrity@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Thu, 10 Dec 2026 05:39:12 +0200:

> git://git.kernel.org/pub/scm/linux/kernel/git/jarkko/linux-tpmdd.git tags/tpm-v7.5

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/833be4f43dc4fbcfc42ff304fb4a6dfc86d6ffb4

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
