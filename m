Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797279924;
	b=SWgFea7yjX4KsxJVpxa3ihaYMhEvFHpp5N5mBM+t2Kqf9S2ev9XJ8/sU9N7QHuJYe3LM
	 vOVkEYgY9+CIkK370L+9FImcMi79AFcUjSw/aVux9f02ekipDoj8ggL3PRzn+virWtr/J
	 RADvNOAm+FwFoyPEIZMpZg0MoM6dGqaydKbkExLBl6uxbZqQXRwSB0KCdvQSf/Rwkd0Bn
	 lMJ06vc50GS47KxiOghMo1bUY7eWkixs1MO9sjJM2Bq0vNzHHx294xAToBIfrTkVXKfQN
	 aVPAUjhvGEiKmcFSLVRrh3q3DR77oV/NdmR/o/axx7BNeqgTn3qTP2YYTA3DniOPSQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797279924;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=1b9cIV/rCiaIKADsCSpxasm6FSktBk7JxIFwVjOqa9I=;
	b=WM/o/y5CDcMqGV+epUFTLE8jlrbDWcAcnjoTtdwRIlx2aWtYX6Y73FhVFEqHgt4eMYKS
	 BIXHqiwnKd1r3kZWJDon9pLgxQJmmbSSYIsYdJnIyd/PibS4DDjOLCHre9uG11PnG4IBa
	 j8Jb7C8y4P2EB//QyvK5CN+XsCSS912hsWH8CXGY8wuP24HOI8leYf3GneHHG1R1EPC+7
	 /6wXcsgbiPKeEJGLOSmz/IZ5dCPdzpu+Cdzsg+BclqueDem3258nXIQXrtAGmusjrbh5U
	 xfqjvt1LweroVybbvTe6e/0XpBtXwa2zUv1EyXr6hkL68pv6vIHS3vFaeZfyHkGgffw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y6jxHq7l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 4EF40606A31D;
	Mon, 14 Dec 2026 20:25:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y6jxHq7l
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id A51501F01565;
	Mon, 14 Dec 2026 20:25:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797279924;
	bh=1b9cIV/rCiaIKADsCSpxasm6FSktBk7JxIFwVjOqa9I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Y6jxHq7ljAckI/ampQiKBpgCzo+6iWof1W9Z2be5wX1QntXqHJgx+Kz0tHifqavrk
	 MecFoTzn4I4/8jg4fi8qNtsCMcPTAeALTs9EExQVNvGjwF4dczTEVaetpsk9Q1/v33
	 Zsnz2D1+Ce+BCj6CiZXkE7MwA1vOSBKqO8XhBc8yWvlnjfEJuEVngoijgLt041JZrY
	 2H+dBlgAA5NPGmy/lzy2nFq5UAfo7il5xTjtABhLvHxw48pXiLX8Bocl55zkgxWToP
	 IhCaaWM52NnAkk9TaZrR5sYXMj5wP23SySDLBVH4rnvxzbaxDogrA5BjAbtKTY/Rcb
	 Zh4+IW8h9oI9A==
Date: Mon, 14 Dec 2026 22:25:20 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: James Bottomley <James.Bottomley@hansenpartnership.com>
Cc: keyrings@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-integrity@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	Alec Brown <alec.r.brown@oracle.com>,
	Ard Biesheuvel <ardb@kernel.org>,
	"Daniel P. Smith" <dpsmith@apertussolutions.com>,
	David Howells <dhowells@redhat.com>,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	James Morris <jmorris@namei.org>, Jason Gunthorpe <jgg@ziepe.ca>,
	Jonathan Corbet <corbet@lwn.net>,
	Jonathan McDowell <noodles@meta.com>,
	Justin Stitt <justinstitt@google.com>,
	Mimi Zohar <zohar@linux.ibm.com>, Paul Moore <paul@paul-moore.com>,
	Peter Huewe <peterhuewe@gmx.de>,
	Randy Dunlap <rdunlap@infradead.org>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	Ross Philipson <ross.philipson@gmail.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shuah Khan <skhan@linuxfoundation.org>
Subject: Re: [PATCH v2 13/32] tpm2-sessions: Authenticate the session
 attributes in the response
Message-ID: <ayBQsCtlao_RglKb@kernel.org>
References: <20261214021420.1799762-1-jarkko@kernel.org>
 <20261214021420.1799762-14-jarkko@kernel.org>
 <32a8d3f585f08d3f19a591c456fc6cf597627dd8.camel@HansenPartnership.com>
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
In-Reply-To: <32a8d3f585f08d3f19a591c456fc6cf597627dd8.camel@HansenPartnership.com>

On Mon, Dec 14, 2026 at 12:19:17PM -0500, James Bottomley wrote:
> On Mon, 2026-12-14 at 04:14 +0200, Jarkko Sakkinen wrote:
> > The response HMAC covers the attributes returned by the TPM. Using
> > the command attributes instead assumes that the two bytes are always
> > identical. Use the byte read from the response for HMAC verification.
> 
> Actually, there's a security reason for the current behaviour: the TPM
> isn't allowed to change the attributes in a response, so if it tries
> the hmac should fail, which is why the command attributes are used.

Thanks, this is definitely a regression.

I'd explicitly reject mismatched attributes in the kernel before HMAC
verification like in [1].


> 
> Regards,
> 
> James

[1] crates/device/src/lib.rs:852
    crates/device/src/hmac.rs:118

Br, Jarkko



