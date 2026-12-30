Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798666725;
	b=ZcY/hVZlx54qJQOuzQrBrT33YSsFd0ArXlSGpIU4uMyvJmnXCZuzaz37W2jOq6gnLbKn
	 wN8r2lpYGk+evAOXCrgulB/lNRG4yu6K8mNiYvGpLfusC7H5IvSpcUsb6sd+I29wNO9eQ
	 mIXkVeO7QtP4oiCbFGCq2nWuX0bar9DJmYWQ0vZkIaRIgvqmh3rPmNjmjuhVHltGzLY5r
	 G3GbEOL8G3bE9M++y/3tDHq9JigNYlSkV98d59tmSyTj6jWo05t0USZGTN8Kukd0i8rwW
	 5qPExOCimKo+AsYWV+ZJavCG/7WbXuRmRrPSZNNCv6VieRRLUekIibRjJq4pEG5QdvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798666725;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=iX5gYaqesvkMFscVEI9lJ+LvtarTBziWeCl1hJGwF9s=;
	b=R6Nues8crT1NHTg7mcthq4oiyzix5T/T+QeG2nkIoNo4XuXzKQ/1eEqWqYaxElEd339O
	 QDdyXRkmf+TpYtbZWw17D6ZEyPNkzUc1kR/lq2TkMTWpxSZYoKRCrt6DZS9h6JINf4Ukj
	 4GMXqiu4pmfQC9tZko2zYneztnEv91lIFg8EyK196RjK2tIOiIORH7CmWGbYo9tmfWVeI
	 gF2QKojSEJfMUGseY6vPnMRBFVrmULHhBEZ0ibDrRzl7EZG/YrI38FrxTQodS/eYpvPrA
	 Wq0J0Rky+rA4oJdIYLnQk5NhQPXx+JavRPIR9iMrrn3ixI3Zcj5fdDMbkkI43H143ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vl3IcMXf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id E35FD606A31F;
	Wed, 30 Dec 2026 21:38:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vl3IcMXf
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 376EA1F000DA;
	Wed, 30 Dec 2026 21:38:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798666724;
	bh=iX5gYaqesvkMFscVEI9lJ+LvtarTBziWeCl1hJGwF9s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Vl3IcMXfDB3HrJVXMRLPp8g8Tb2tfVhvH5r6JSRh3csM5K7nDPrVkdwnFPZ8Iu98q
	 XNB5SEEs3zVgr1j9v4AwB0f9YW+aSOjXEE6hakqaENyWOJfeb//Cohq91yTN6S3afv
	 RMOudGjMgmSDrMZIZDWuCdXFsyCUUy9NMQADSZ6jwM/300DrMkmGhowhK9VJeGffOG
	 M1vKlvw+WRMA8227lDMhRHbQyf7VQrZ+Tpt+PZH0TL/HfkYyHhMKNmE4dOxD3fq+QK
	 1C4hkGv2DfeI3fb95vec4/zONSDSvJHcyeeA0LTq1r/t/5a2dW+VREGKlLOjDlarr9
	 0fXNDyb51W+CQ==
Date: Wed, 30 Dec 2026 23:38:39 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Sasha Levin <sashal@kernel.org>
Cc: Ding Feng <dingf3ng@gmail.com>, David Howells <dhowells@redhat.com>,
	Ridong Chen <ridong.chen@linux.dev>,
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
	"Serge E . Hallyn" <serge@hallyn.com>, keyrings@vger.kernel.org,
	linux-security-module@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] KEYS: don't stop at a shortcut when looking for
 nested keyrings
Message-ID: <azV5398xWtsufwRE@kernel.org>
References: <20261214034052.28465-1-dingf3ng@gmail.com>
 <ayrbb0HcE3ti8lLn@kernel.org>
 <azRkeOHWAMXQqtWg@kernel.org>
 <20261230210147.18119-1-sashal@kernel.org>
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
In-Reply-To: <20261230210147.18119-1-sashal@kernel.org>

On Wed, Dec 30, 2026 at 04:01:47PM -0500, Sasha Levin wrote:
> On Wed, Dec 30, 2026 at 03:55:04AM +0200, Jarkko Sakkinen wrote:
> > Sasha, I don't think I've ever addressed stable-only patch (will
> > not go to mainline).
> >
> > How should I proceed with this?
> 
> If you think it's ready, I can just pick it up directly for the stable
> trees. You don't need to do anything else.

Yeah, I think it is ready.

Just in case:

Reviewed-by: Jarkko Sakkinen <jarkko@kernel.org>

Thank you!

Br, Jarkko
