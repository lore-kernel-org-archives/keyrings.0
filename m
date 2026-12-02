Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796216333;
	b=DuRO4TP2dYDZMQ/CqEO1FNW9fM2enHImmWnV930GPsyed/jFs9Yap54lPTSKDTCrVTCQ
	 QyLzFCP+riFZCx0RfZWVLmmmnDyMYx2kdfnZnegA4AARdTlNJIFVWTUpp10IqefFfXLza
	 ADGSGd0kf04EqmzMZWI+S7qYze8gl8FLUvEpDEPQkFH/cYhSQcX0RPPDx9KhZ1EWja7Wa
	 CZZ5S64AdhN8dZHvFYkZX0V5h2N8hpsjc+QvMP+kfZlVfcf09EAMsEX7fK8QS+lVbtpvh
	 JBJuu0OfpuF8aUl+Vz7U0sVqoH4wPyClF8PFb28sDZal7EfXsHizJcNezO+WvhdtCuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796216333;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Spam-Level:
	 X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:X-Spamd-Result:
	 X-Spam-Score;
	bh=rfJYleP8Sqt047DtnUGxqLLjnnfKeshVsmP5GGk+q3Y=;
	b=klCk4k788EzvGct7NC4kI3lEKzIFGMqUbL+TIOLq/tOyT8ZJvyjXYmPr/lQXtfpmdIuX
	 sa+lOreVL5vf4IyQroXGbgNfTUdeU17pHYrwSZ6+PY5H8uuHeyxUXFB9sAUKv9mavecoG
	 /NUc0EoSLVmW6PYNfJhcvu7ixbE3ZcrbYI6KllbvZByw90uaHoM4F5JHtS8zkQ0vzKjQp
	 4jWY19K6UpR/tEXhpebUJ+9y33TAe0fL/cV6evJjWJHd4lVkpPCShxLfJFNAVkFWWLESH
	 jcbX9rQbgSEGsg3FgJOVan+mTHB5xXrnoZ4Ye4raaBg49p6T2RoBlHSVdRAxRKCU14g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=SoKZYXaR;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=kMwvxTh0;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=F+jWHXlC;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=T6Fz8TBV;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64E9F606A322;
	Wed,  2 Dec 2026 12:58:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64E9F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=SoKZYXaR;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=kMwvxTh0;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=F+jWHXlC;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=T6Fz8TBV
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 0EA6E1F84A;
	Wed,  2 Dec 2026 12:58:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796216330; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rfJYleP8Sqt047DtnUGxqLLjnnfKeshVsmP5GGk+q3Y=;
	b=SoKZYXaRrwT7i49jfrFo27THQZ8KSXt4G2+fTVrk7zlucri4pve4VfvRKGz0qxNbaOsA01
	0OabyVBH4BshwBJswWLRYqp/2UBybvPnMfJyuF+Sg4J83HDvufTBNFV0jJ2tp37FlfDwWR
	clGl77bKAsGPiVGQrh6R0kaP5ugY/Lw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796216330;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rfJYleP8Sqt047DtnUGxqLLjnnfKeshVsmP5GGk+q3Y=;
	b=kMwvxTh0W8CKuhlZ0pJUQmzfVrssG7wh5+jbOs9M966LVR6Gg6Ud1lyjItmBdESbkfj/Vs
	Sjk0Nxq5YnaQGTCA==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=F+jWHXlC;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=T6Fz8TBV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796216329; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rfJYleP8Sqt047DtnUGxqLLjnnfKeshVsmP5GGk+q3Y=;
	b=F+jWHXlCrd+VZfGX9MWRRrkbLSUhZhBUk/vi8c0bUeSuY2HGzvUFrFP30Fg2pO9680WD3N
	lNGqoMMjUhdqwUCSw3wGrMN8xgfcxDvv2dVUoTxJhZJq0MhMEHO94UyHOsUKc3GVY/S+9f
	GazpBJX1zfKZr7OaeVpg46ikgV3Yf0k=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796216329;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rfJYleP8Sqt047DtnUGxqLLjnnfKeshVsmP5GGk+q3Y=;
	b=T6Fz8TBVjrFpIg4YE1LYHZWJZZNBVHIlxNB8kyI4armd74r4SGmKTA0EWTEgO7AYS+f7/b
	cX1KLI7z89Gu0VBw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 9067213505;
	Wed,  2 Dec 2026 12:58:48 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id bvaeGQgWEGsdBwAAD6G6ig
	(envelope-from <hare@suse.de>); Wed, 02 Dec 2026 12:58:48 +0000
Message-ID: <4a471c28-37d6-4473-8985-32ecfcd6cfc2@suse.de>
Date: Wed, 2 Dec 2026 13:58:48 +0100
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 09/14] nvme: allow to pass in key description as dhchap
 secret
To: Martin Belanger <martin.nvme.dev@gmail.com>,
 Hannes Reinecke <hare@kernel.org>, Keith Busch <kbusch@kernel.org>,
 Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
 Sagi Grimberg <sagi@grimberg.me>, Chaitanya Kulkarni <kch@nvidia.com>,
 Eric Biggers <ebiggers@kernel.org>, David Howells <dhowells@redhat.com>,
 Jarkko Sakkinen <jarkko@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
 keyrings@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-hardening@vger.kernel.org
References: <20261126-dhchap-keyring-v4-v7-0-ee438ffea527@kernel.org>
 <20261126-dhchap-keyring-v4-v7-9-ee438ffea527@kernel.org>
 <17a445a0-16ef-452e-a174-5bb09940d3fc@gmail.com>
 <2900913f-d7b2-418f-9a1d-4c7c5c8879a6@suse.de>
 <92bd7230-87cf-42e6-91ba-05e62bd6f2e5@gmail.com>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <92bd7230-87cf-42e6-91ba-05e62bd6f2e5@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 0EA6E1F84A
X-Spam-Level: 
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spamd-Result: default: False [-12.00 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	XM_UA_NO_VERSION(0.01)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCPT_COUNT_TWELVE(0.00)[20];
	FREEMAIL_TO(0.00)[gmail.com,kernel.org,kernel.dk,lst.de,grimberg.me,nvidia.com,redhat.com,lwn.net,linuxfoundation.org,infradead.org];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	DKIM_TRACE(0.00)[suse.de:+];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received,2a07:de40:b281:104:10:150:64:97:from];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DWL_DNSWL_BLOCKED(0.00)[suse.de:dkim];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TAGGED_RCPT(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.de:dkim,suse.de:email]
X-Spam-Score: -12.00

On 12/1/26 12:27 PM, Martin Belanger wrote:
> 
> 
> On 12/1/26 05:21, Hannes Reinecke wrote:
>> We have been there before with the TLS keys, and found that using
>> serial numbers to identify keys is really a bad idea if you want
>> to store it in a configuration file.
> 
> Agreed, and I did not mean that. A serial cannot go into a
> configuration file. It changes each time a key is added to the
> keyring. The configuration holds the key description.
> 
>> And there's an additional attribute dhchap_key and dhchap_ctrl_key
>> which will display the key serial.
> 
> You are right, v7 already has them, and I missed them. libnvme can
> use the presence of this attribute to detect keyring support. That
> is all it needs. For everything else, the description that
> dhchap_secret shows for a pre-provisioned key is enough, because
> the kernel accepts it on connect.
> 
> On the names: I would still prefer kxchap_key and kxchap_ctrl_key.
> These attributes are new ABI. Base 2.4 renamed DH-HMAC-CHAP to
> KX-HMAC-CHAP because the key exchange is no longer only
> Diffie-Hellman (ML-KEM). The same key is used with any of these
> key exchanges. Also, nvmet configfs already has a dhchap_key
> attribute, and there it holds the secret. A host attribute with
> the same name that shows a serial would be confusing. The
> existing attributes keep their names.
> 
True; but I'd rather defer the naming change to a different
patchset. Lumping it together with this one will get too
confusing.

>> To honour you original request of not allowing to rotate
>> pre-provisioned keys we could return -EBUSY (-EINVAL?)
>> when someone writes to dhchap_secret / dhchap_ctrl_secret
>> of a pre-provisioned key, and allow writes to dhchap_key /
>> dhchap_ctrl_key for pre-provisioned keys.
> 
> My request was a little different. A pre-provisioned key should be
> rotated in the keyring: keyctl update changes the payload, the
> serial stays the same, and the next authentication uses the new
> key. I would like that to be the only way to change such a key.
> 
Okay, we can do that.

> So I would prefer kxchap_key and kxchap_ctrl_key to stay
> read-only, as in v7. A write can be added later if someone needs
> it. Once it is released, it cannot be removed.
> 
Okay.

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich
