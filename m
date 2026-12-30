Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798664510;
	b=XoMPAGFumK2o3ZHmBlt9doYJoQEDDnDvJBo/ExEHkWUXuTwV2kNOQL+c/FQ6I+FjTk7l
	 T0MrnI0NmMYNueyA8iPs7rZBGnVI0hbJqG7uPYKsX6uKj64B+QP4KP9LZptxtT5Mm8Tck
	 mHVh0B1vn4/L/+2oePZ/tUSzvOPlRQEyxKXhuysb/NNNvSna9PC0md75rUOgXkJvBe875
	 BbK207rF3BbLbmoQVIMWybAt28RiTI/FAWGfz5w3snTD6troPLeF9wCUW6rUI2o/rczCj
	 buog6gGFcirJIUDgUDlClGbjmpX0cXKjAMe5Zcq7N0W4EQjPGcKZA0tFh2lFG5jjhSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798664510;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=4i/5/or5R/vG6mxF6YNB9vEAtVzvxOxZ8gviwt9aZfk=;
	b=M8ckWjCHfSD/e/8Z3RZiLsLs9SncynSga89tH/mb3FvL1txC2xt/BsIltmewmqk/iagx
	 udNPbr9FOXNJGSPoMv21g+8wH+n51ChwDiu6xTDUsGQ5mCnVhPe1+104j4QPRF3gUVR8m
	 B4Pg0Z4HMuxRvIDC1iArfs+3uxROEhrucI+hDMjN8vDEha5YjPaNek9ppDOAHHZVBQB49
	 +ewxDQQF8BXyePXrYsPQqY7sVetVjj3ZB8ePtRihKpTrGzSuaJHSXrFNYILos2dStd2+7
	 5FA0Cbv3iO8Jly9/skkDo4fekkAUJ4U0dPAeRdCFuldnVdGOP8whGKFg7EtuH6uaA5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PcHa4KQE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF9A1606A31F;
	Wed, 30 Dec 2026 21:01:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PcHa4KQE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68AE11F000DA;
	Wed, 30 Dec 2026 21:01:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798664509;
	bh=4i/5/or5R/vG6mxF6YNB9vEAtVzvxOxZ8gviwt9aZfk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PcHa4KQEAjEwUW0rqm1QkbQ0UzkQ/9sGxA7JJPnftfdhY9QMYq0Cixsb5EAHyXJ0Q
	 MFtsMr8S5Wu/BV7+3401TqRu3xVJGsbZCn6cRvI0+qpmbmnJSKa8bFPZbq11OgIRQM
	 XFvFGozXbCBFKpsgJ5QSwjWRLK6PaYZGBVPGtVG8jx/IQ1876RTPJlc14d8hSgbun9
	 XxVE7JLanpVGIEw742yVc87ZcFsHXsgxtAjQ0+OUZOJd4mjbKllubpwC7XN6VCDmzM
	 xzXeHzbEGCXxLr3dwr5Aj8uIWCIdpiJrUqayvSNsqEjZtlwgsWyh4O5zJhGZl+9zGd
	 OSnPXaz5aWy6g==
From: Sasha Levin <sashal@kernel.org>
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: Ding Feng <dingf3ng@gmail.com>,
	David Howells <dhowells@redhat.com>,
	Ridong Chen <ridong.chen@linux.dev>,
	Paul Moore <paul@paul-moore.com>,
	James Morris <jmorris@namei.org>,
	"Serge E . Hallyn" <serge@hallyn.com>,
	keyrings@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] KEYS: don't stop at a shortcut when looking for nested keyrings
Date: Wed, 30 Dec 2026 16:01:47 -0500
Message-ID: <20261230210147.18119-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <azRkeOHWAMXQqtWg@kernel.org>
References: <20261214034052.28465-1-dingf3ng@gmail.com> <ayrbb0HcE3ti8lLn@kernel.org> <azRkeOHWAMXQqtWg@kernel.org>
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

On Wed, Dec 30, 2026 at 03:55:04AM +0200, Jarkko Sakkinen wrote:
> Sasha, I don't think I've ever addressed stable-only patch (will
> not go to mainline).
>
> How should I proceed with this?

If you think it's ready, I can just pick it up directly for the stable
trees. You don't need to do anything else.

-- 
Thanks,
Sasha
