Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797280739;
	b=iOycdLgJ06+UCYVg80pNDQyNXVTR24ttSAtvLsNDa/VL0Z3/QLVX+041AMnshOy89WLI
	 PCHmZOWbi+ff2YbthpIDNNUU4I1nyh8uwom7TeMvS1rM9d2YliRlA2nkNWvlLKh6+fwGE
	 ZDgvqTVWx3nvyojXAkfaDIzep3RF0SPrwEABqBrhJKIFwYcL6WZbwoo7hYWW555xf4RCE
	 BE/a+KwBVs1ELjqVrAF9ubi7JLk5v/TQ5LQky+SLCs6Pc9sr4VH+6CPaB7Brlah0eiGJj
	 nV5Ry6Bu17mq+e/QNA/F1bDOHga0Z1zZ1paZeC7zqHUVzK4f/l3+YToGbBxlMKjSW/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280739;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=N8Uk9XrpWAIQMOwHqnJ3aKSHKJrNtLHVEZp6aeDFi4s=;
	b=3N4zaMbhBNghg31VFAqvQml3wTTve37KRkaovBDSGRVuQr2JNXDaOP8PYzuyrGnkbLjn
	 F7hWR6vSLXMEu/xfLpsfOLKbpr847UNwyOJPtgE+eo43fBFbLkygOtvv3lomGm1siMTj5
	 R3nBJtO4bhk9q+GVDJzHK356kUBoZxn4OW98XRFsOT0tAfkc517NtQdF0IF67NUecX3MW
	 OGwEzifj7zUrA6PHyEvL9KgXd+r8f8cpSi4UCf3YUBF1dHAoz1O1V2OlWrsnzMSfHDEr1
	 bOER8CHIBR+cnyx0JmPdYdm5pnul9U0O03nFkDNO+qYEgKIi4P2H7thFpzYbCmIkacQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QgiALTHw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 6DF4B606A31D;
	Mon, 14 Dec 2026 20:38:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QgiALTHw
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 7BA471F00936;
	Mon, 14 Dec 2026 20:38:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797280739;
	bh=N8Uk9XrpWAIQMOwHqnJ3aKSHKJrNtLHVEZp6aeDFi4s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QgiALTHw3skIDIF6e/t7elE4itiKd23JIKKjBqiNkwjeUGDsyxU+cvdEx4a1EnjV6
	 wK6tq45jWf7fGMHhI//pybmlx86q4EoUequufax4rpRGSGfqYR5DkkCF1VdUNWVZJW
	 Q+wb1bzrvBOdm2tKIqL8/u+fwzIfRFVKc3GYmELeDvRV4Cbex/M34itOL7svYYWgCW
	 4Asw6tkRnk6IZ0MCw3H/6anOUKwzIhafHWjA9BvkPlUeh8Qlpx6EE5BmWbxOjhHtDb
	 cU+nZ3eezlXcD/7rbNgQIK731HabPIXSu7Gt9Hl7AC6YENzQKVaxSpsa4JVOhctQ78
	 U3sE4mYl7oNIg==
Date: Mon, 14 Dec 2026 22:38:55 +0200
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
Subject: Re: [PATCH v2 29/32] KEYS: trusted: Support TPMKey PolicyOR branches
Message-ID: <ayBT319uW3J5ajJR@kernel.org>
References: <20261214021420.1799762-1-jarkko@kernel.org>
 <20261214021420.1799762-30-jarkko@kernel.org>
 <f93c6958f38149d82a46a205e94842cd69209dac.camel@HansenPartnership.com>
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
In-Reply-To: <f93c6958f38149d82a46a205e94842cd69209dac.camel@HansenPartnership.com>

On Mon, Dec 14, 2026 at 01:43:56PM -0500, James Bottomley wrote:
> On Mon, 2026-12-14 at 04:14 +0200, Jarkko Sakkinen wrote:
> > A PolicyOR digest alone does not tell the kernel which assertions to
> > execute. Follow the tpm2-library policy compiler: each branch starts
> > with PolicyRestart and the closing PolicyOR supplies the ordered list
> > of branch digests.
> > 
> > Verify each branch before replay and hash the concatenated digests
> > without their wire lengths. Skip the remaining alternatives after a
> > successful branch and try the next one only on an assertion mismatch.
> > Also accept a single path whose digest is in a PolicyOR list.
> > 
> > Allocate the branch stack for the root and at most one branch per
> > command. Keeping the digests on the kernel stack exceeds the default
> > frame size limit on i386 with Clang.
> 
> The current ASN.1 spec has no PolicyOR statement, largely because it
> already contains Signed policy, which is effectively a mutable
> implementation of PolicyOR ... and you can make it immutable simply by
> shredding the key if that was the desire.  The reason is it's simply
> easier to add single policy strands to existing keys one at a time to
> make up the complete OR policy ... which can't be done with the true
> policyOR because it has to be created all at once because of the lack
> of mutability.
> 
> However, if PolicyOR were to be implement, it would be implemented
> identically to how signed policy works using the authPolicy sequence.
> 
> https://www.hansenpartnership.com/draft-bottomley-tpm2-keys.html#section-5
> 
> except that the prefix in 
> 
> https://www.hansenpartnership.com/draft-bottomley-tpm2-keys.html#section-5.1.2
> 
> would allow for the PolicyOR as well as PolicyAuthorize (and the prefix
> would become mandatory).  That way the same mechanisms would easily
> work for both.
> 
> You can see how this works (for PolicyAuthorize) in the original policy
> patch posting:
> 
> https://lore.kernel.org/linux-integrity/20240524130459.21510-7-James.Bottomley@HansenPartnership.com/
> 
> Where most of the added complexity is processing the signatures and
> looping over the policy strands is quite easy.

I'll extend to PolicyAuthorize as it does not require a lot and is
important, and retain Or.

> 
> Regards,
> 
> James

Br, Jarkko
