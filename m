Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531142;
	b=dii3IvKkiP1+m0mcfeqHS5rVjytSov9eMkr2q9ck0zR1gxtLTq3S1W7Pgky/+FjdyoUG
	 Fcrecg0+JkCf7Qw2lTS9z/SVRhl5D1jvht7JjQlQQhOmNtGWyH2QZio7FUOzTOeLXg5tu
	 J0dx/TX0Hi+1DsNfz005IaWqQt/T2Cwn5nIE97eJa6T1CD1rGLA27r0JZ6oQTFRDsvNeC
	 0FMhNnOqORMTT9D7u2VUCYPa7KqqS89IhpFFyllQ/43Z+W94mKVSubXw85oPfjpjJ7Cz1
	 o59kIKR9NP4kMzz6yuDdlkSJOyHXACeobSe6J8JE0/4SQYosl8XtOBWAg5g9MF8WaGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531142;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=BKb1aNDVPCuWwGk0Y6LBf2ikqYG6UC7nWG9dbrz6vH4=;
	b=JSTyqfXuB9EYAofP5Wz/sI/q48a1Ht1LYsdVoHTSVa9aFpzWUtri1luuhiZb0dPuKiGD
	 gdWdZu9YRzx7HJN6tm/CbLsQI1QXq1Yes65a2E+zCIFkktCDcamel/ueH8qP45ByXIL7w
	 uTsufM9k14jHdaG/MFNisw3vMVkxQ7cKgc7Q7zt2ehY3eOeJVk0ISUagvAe1HV+Xle8e/
	 C8tRpghelqukY6sKBidPSC6A9Xir+eRpAdvA3kffWxrQLdXBnwTnXMJyRzhgsPC1POfsg
	 yQQ8yo7llsdIJEHpFE2FVUcR5ORWLgzLUyvr0o3ePUbEn/mO6K4NqdZ/F5il8nip9/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oQ23FjeT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 7DA46606A323;
	Thu, 17 Dec 2026 18:12:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oQ23FjeT
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id D07311F000D9;
	Thu, 17 Dec 2026 18:12:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797531142;
	bh=BKb1aNDVPCuWwGk0Y6LBf2ikqYG6UC7nWG9dbrz6vH4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oQ23FjeTI1fAwhbAtUdYbQ6yMY6gUxwv7k64f1NPFQagCLmKngWPpAtF1QmOlZIVa
	 DhafFwuOE3ZTajzYfOdAdxsptjJF7jef8bZrhoNHzgWtF57sQRp5p63V1Lrvm0VzPG
	 3W6v/tZkzwLr8Mos9Ll7wKS50j5VTfS+1JxmgMemw0lgWBX4k68NK7JhRhKk1o0Pfo
	 MBdQXnuPNajwoO3bf51EPu0FEVlDCoQbmeP0EZd+vlg55du5DHo/I3NeDmFABA4hMt
	 h9VV3pZCXd3R7XkFv6ETfOADXdru6xjbxygRHHrKMVASDWBTuL1+xm6ie42+muwGay
	 QkAKaIBarcdMw==
Date: Thu, 17 Dec 2026 20:12:18 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: James Bottomley <James.Bottomley@hansenpartnership.com>
Cc: sashiko-reviews@lists.linux.dev, keyrings@vger.kernel.org
Subject: Re: [PATCH] selftests: tpm2: fix wrong output directory
Message-ID: <ayQmAsn1ibN4qgmE@kernel.org>
References: <19188b11e2eb233e1c82ffc257677492403c1ff1.camel@HansenPartnership.com>
 <sashiko-outbox-275769@kernel.org>
 <5932d49d7bfb99fa6c4f85af6044fd5a3e8a9ed6.camel@HansenPartnership.com>
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <5932d49d7bfb99fa6c4f85af6044fd5a3e8a9ed6.camel@HansenPartnership.com>

On Thu, Dec 17, 2026 at 12:36:11PM -0500, James Bottomley wrote:
> On Thu, 2026-12-17 at 17:29 +0000, sashiko-bot@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 2 potential
> > issues to consider:
> > - [Medium] selftests: tpm2: SpaceTest/AsyncTest setUp() fail when
> > OUTPUT   unset or empty
> 
> It can't be unset or empty in kbuild.  I don't think we support running
> selftests tests outside of the kbuild environment without setting the
> necessary environment variables.

Agreed.

> 
> Regards,
> 
> James

Br, Jarkko
