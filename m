Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797600107;
	b=yihJLNPJOXAmlH91Wj/I4PtsCZ/Pz0yTLDH/WIbT5SugV1gD5CgxZG0WWhxhfNwS4pwI
	 5Bbo1+BY6bdQi9oh3uGJOsD3NjSEEguCZxf4IFY99VPufzZtGmIWmmLOBueLTGq/RUr4y
	 jI+utJF/tJfmV+7/9W0Wu0YXzuDapzuqctmganeu2uGx81g0ahFK2Rv5uLmQziyvZzhEY
	 Lx5TjaUZAo0quwv1SEHio8tWm8ebb3uRnKWY7Ude//J8m8uixn2nOWYPSPlDY2OaBNu8B
	 l1ku0twJKL52HTDX/f4F1lsXoIdIb3ypvQkqizh+ZLSK6tHOpnlk4gjhQ/CWc2q9gTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600107;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=VL2EH9U0L6eZ7Um4hyzAb9pdLUjee3lOtyicEYtdgJw=;
	b=RTSHvSg5CRYPoKYnR7L5zIiooFa/k3KzxP3ROq9f/6igvzIfRfPwqZ4myE6ZvbT2peHI
	 lvtg7oU/neoS6MbWzLwzjKO4yd4ODtvForD1uENPpMaN0bAEewyxWQ1w+nNScRQlBlCAn
	 U+yp+woWFphUDNK/tSPohgpaLuXV00q6nnHYRoOmiEEivMZ+rFrj9GD2kkAgAHo4O6V2F
	 pqTZ0gFLfeUxU8ys02eU4zD/IqR5hwlQyPgICoQ9R0G4uzV/HEDHlmV7clMO4caiYaSFP
	 NsHfwb6OcLkrjTV/PLdyq8CBTqkUg0Uuvk9SZgIe29H/v3sfvZCpUCvMxFx4c4X9fOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Adb3PpLs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 0E238606A333;
	Fri, 18 Dec 2026 13:21:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Adb3PpLs
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 1CD041F008B5;
	Fri, 18 Dec 2026 13:21:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797600106;
	bh=VL2EH9U0L6eZ7Um4hyzAb9pdLUjee3lOtyicEYtdgJw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Adb3PpLstR4yCMu1qQfVnWFhU3JlCD+JIwXyPMWiSOVOpnA05h51Dh8BSwxBQOZ8W
	 csRT7yPynmVMGj06+//mplSVQfAeYJH8Y3qmul0ExfyNmDpGx4uAfDgNe1dknUjTca
	 +FLhGs0QPaxyhl9Ik/aDdI6QNk90RPFZdUJW8U7T7qumtHBnRK3Nsc8yLFTfaPixCy
	 dL5b0nXLMNEuyJGSGgScvoWsb0XwVmKY4IsFo6WAtLk7xA33c9dsNnCWhfa4cXQqKb
	 T0rD6OXQS0ZEaOLNyUbat2ItZwVQvXhDocby5t9/nfiprsjdKsWKUeuG1TF2kA8UjT
	 KFwCCEgvUg8eA==
Date: Fri, 18 Dec 2026 15:21:43 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Hannes Reinecke <hare@kernel.org>
Cc: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
	Hannes Reinecke <hare@suse.de>, Chaitanya Kulkarni <kch@nvidia.com>,
	Eric Biggers <ebiggers@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
	keyrings@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-hardening@vger.kernel.org, Ben Boeckel <mathstuf@gmail.com>,
	Martin Belanger <martin.belanger@dell.com>
Subject: Re: [PATCH v11 04/11] Documentation/security/keys: fixup function
 name
Message-ID: <ayUzZ5f6s4ATa1jG@kernel.org>
References: <20261218-dhchap-keyring-v4-v11-0-4f55c49de35a@kernel.org>
 <20261218-dhchap-keyring-v4-v11-4-4f55c49de35a@kernel.org>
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
In-Reply-To: <20261218-dhchap-keyring-v4-v11-4-4f55c49de35a@kernel.org>

On Fri, Dec 18, 2026 at 01:58:33PM +0100, Hannes Reinecke wrote:
> The function is called 'key_validate()', not 'validate_key()'.
> 
> Reviewed-by: Ben Boeckel <mathstuf@gmail.com>
> Reviewed-by: Martin Belanger <martin.belanger@dell.com>
> Signed-off-by: Hannes Reinecke <hare@kernel.org>
> ---
>  Documentation/security/keys/core.rst | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/Documentation/security/keys/core.rst b/Documentation/security/keys/core.rst
> index 37ed42382f1672a5c822e7a042b077ffb84c7abd..c0f69e93e0c5f0efe0ae2e7a45a3a40391346423 100644
> --- a/Documentation/security/keys/core.rst
> +++ b/Documentation/security/keys/core.rst
> @@ -1306,7 +1306,7 @@ payload contents" for more information.
>  
>   *  To check the validity of a key, this function can be called::
>  
> -	int validate_key(struct key *key);
> +	int key_validate(struct key *key);
>  
>      This checks that the key in question hasn't expired or and hasn't been
>      revoked. Should the key be invalid, error EKEYEXPIRED or EKEYREVOKED will
> 
> -- 
> 2.51.0
> 

Reviewed-by: Jarkko Sakkinen <jarkko@kernel.org>

Br, Jarkko
