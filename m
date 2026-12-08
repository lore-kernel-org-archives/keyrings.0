Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740977;
	b=dHgfVCzX0wamr6NZW3T/bkJ1M6A2/tP1wF6vmNSlp7rVZ3+cgr0ySW78eqbytcfqwfqI
	 npT9G4q/BlNwWVMGRoYxRWvtKNi5jwfIGwVpu8Vgm0+CwxF7/aTT2/bca0TqNde0gadAU
	 huVs5yR0HexA/SKd0uCKe8Mn/zud/nt15i4R961WmyBREtx+waW4EebJ1oQvWY2yjh4Cf
	 Sdm5LOspkj6+GGZY8XrJo0MdSH1TWhRQwBcY1JJnNY3p5GgT6OBSjYg+DI7bD5jhMPboG
	 uW8v+DOc37KhRAsZ6wb0XPaK5J/uV6ylDNWa6hBmHQ9jGSjio/OgYgvdo6uG8kbu/Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740977;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Spamd-Result:X-Rspamd-Server:
	 X-Rspamd-Action:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Rspamd-Queue-Id;
	bh=ymBgyxrr1keUBHkvJxz4YhGmhhuJbJlPX92a4tB5mEY=;
	b=4H4HTcFFxWXmDRvihSP2l677PFM5HpXQm78m3VnxGDonh/SS6sLRH+H0m8zMF9FSCPlB
	 BaoZSGxE6k0+CkMMBQiF2GXduAYe2tEe69WRbc+3FFlOWL+8vkDBhUX5w2OP6DZlWxRhZ
	 vwaDOyfg0chr6heoWxcqG0ro4Y0Oh5/rEtLqnhemgpPFxEgijNlB8U5nd+696rT9nWoHX
	 8/6Gl0o7tky5SW5EAlRzkvId4DD2PGZmDDKztz+Z78/uWsVFbOge4vom39eeAix2gGsXG
	 7z4ERDQjVkOz0J/D6t/W5Q8Y+5x6AHJd/3sMEGoDxsaK/Cgt3XeycoXPJq47G//dVkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=oNEnDapp;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=+WJEGuYB;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=oNEnDapp;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=+WJEGuYB;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DC28606A335
	for <keyrings@vger.kernel.org>; Tue,  8 Dec 2026 14:42:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DC28606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=oNEnDapp;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=+WJEGuYB;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=oNEnDapp;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=+WJEGuYB
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 1C3D31FE13;
	Tue,  8 Dec 2026 14:42:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796740975; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ymBgyxrr1keUBHkvJxz4YhGmhhuJbJlPX92a4tB5mEY=;
	b=oNEnDappE6WNsbtJarQYsphsOOaHu6QzeMOoCrkpsjur0e8zFQiE6x++NFvp/XJPmyijBd
	O7FkoqqcQCfDcjlE8HWHbS6SN1lATL2TWq5eaKhlYZxJ5cSLraziGEa2wry8Wodx3RjjtP
	M+IwPucgMLq9msZ7Z/DGoR5lHV1GzNU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796740975;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ymBgyxrr1keUBHkvJxz4YhGmhhuJbJlPX92a4tB5mEY=;
	b=+WJEGuYB2nWB/82hp6KD3FQ9Jr5bH+ZVC/uhIqA6i3ajDfIDecWBS2gTANVOkvzmLHORKj
	Fbm9+rBb7TZelVBw==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=oNEnDapp;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=+WJEGuYB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796740975; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ymBgyxrr1keUBHkvJxz4YhGmhhuJbJlPX92a4tB5mEY=;
	b=oNEnDappE6WNsbtJarQYsphsOOaHu6QzeMOoCrkpsjur0e8zFQiE6x++NFvp/XJPmyijBd
	O7FkoqqcQCfDcjlE8HWHbS6SN1lATL2TWq5eaKhlYZxJ5cSLraziGEa2wry8Wodx3RjjtP
	M+IwPucgMLq9msZ7Z/DGoR5lHV1GzNU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796740975;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ymBgyxrr1keUBHkvJxz4YhGmhhuJbJlPX92a4tB5mEY=;
	b=+WJEGuYB2nWB/82hp6KD3FQ9Jr5bH+ZVC/uhIqA6i3ajDfIDecWBS2gTANVOkvzmLHORKj
	Fbm9+rBb7TZelVBw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id BFBA0134C6;
	Tue,  8 Dec 2026 14:42:54 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id d9oeJm4XGGsoMwAAD6G6ig
	(envelope-from <hare@suse.de>); Tue, 08 Dec 2026 14:42:54 +0000
Message-ID: <2feb29d1-dc9b-4eb4-8314-42bdb6d11c68@suse.de>
Date: Tue, 8 Dec 2026 15:42:54 +0100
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
Subject: Re: [PATCH v8 03/15] nvme-keyring: drop nvme_tls_psk_revoked()
To: sashiko-reviews@lists.linux.dev, Hannes Reinecke <hare@kernel.org>,
 Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>, Eric Biggers <ebiggers@kernel.org>,
 David Howells <dhowells@redhat.com>, Jarkko Sakkinen <jarkko@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org
References: <20261208-dhchap-keyring-v4-v8-0-78b559207d47@kernel.org>
 <20261208-dhchap-keyring-v4-v8-3-78b559207d47@kernel.org>
 <sashiko-outbox-256498@kernel.org>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <sashiko-outbox-256498@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spamd-Result: default: False [-13.50 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	XM_UA_NO_VERSION(0.01)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCVD_TLS_ALL(0.00)[];
	ARC_NA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[17];
	MIME_TRACE(0.00)[0:+];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	MID_RHS_MATCH_FROM(0.00)[];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	DWL_DNSWL_BLOCKED(0.00)[suse.de:dkim];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.de:email,suse.de:dkim];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	DKIM_TRACE(0.00)[suse.de:+]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spam-Score: -13.50
X-Spam-Level: 
X-Rspamd-Queue-Id: 1C3D31FE13

On 12/8/26 1:45 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] nvme-tcp: nvme_tcp_tls_done() breaks reconnect stop on
>    revoked/expired keys
> --
> 
> commit ddbd293718c4f3f17c0923edea5838c583a741d3
> Author: Hannes Reinecke <hare@kernel.org>
> 
> nvme-keyring: drop nvme_tls_psk_revoked()
> 
> This commit replaces nvme_tls_psk_revoked() and nvme_tls_key_lookup() with
> nvme_tls_psk_validate_key() using key_validate(), and updates callers to
> call key_lookup() followed by nvme_tls_psk_validate_key().
> 
>> diff --git a/drivers/nvme/host/tcp.c b/drivers/nvme/host/tcp.c
>> index 62a594b8ab9bf..55710558b4ea7 100644
>> --- a/drivers/nvme/host/tcp.c
>> +++ b/drivers/nvme/host/tcp.c
> 
> [ ... ]
> 
>> @@ -2037,18 +2038,26 @@ static void nvme_tcp_tls_done(void *data, int status, key_serial_t pskid)
>>   		goto out_complete;
>>   	}
>>   
>> -	tls_key = nvme_tls_key_lookup(pskid);
>> +	tls_key = key_lookup(pskid);
>>   	if (IS_ERR(tls_key)) {
>> -		dev_warn(ctrl->ctrl.device, "queue %d: Invalid key %x\n",
>> +		dev_warn(ctrl->ctrl.device, "queue %d: key %08x not found\n",
>>   			 qid, pskid);
>>   		queue->tls_err = -ENOKEY;
>> -	} else {
>> -		queue->tls_enabled = true;
>> -		if (qid == 0)
>> -			ctrl->ctrl.tls_pskid = key_serial(tls_key);
>> +		goto out_complete;
>> +	}
>> +	ret = nvme_tls_psk_validate_key(tls_key);
>> +	if (ret) {
>>   		key_put(tls_key);
>> -		queue->tls_err = 0;
>> +		dev_warn(ctrl->ctrl.device, "queue %d: key %08x invalid\n",
>> +			 qid, pskid);
>> +		queue->tls_err = ret;
>> +		goto out_complete;
>>   	}
> 
> [Severity: Medium]
> Can assigning ret directly to queue->tls_err prevent reconnect attempts from
> stopping on revoked or expired TLS PSKs?
> 
> Previously, nvme_tcp_tls_done() mapped all lookup errors to -ENOKEY.  Now
> nvme_tls_psk_validate_key() calls key_validate(), which returns -EKEYREVOKED
> for revoked keys and -EKEYEXPIRED for expired keys.
> 
> When that error propagates to nvme_tcp_reconnect_or_remove(),
> nvmf_should_reconnect() only stops retries for -EKEYREJECTED and -ENOKEY, so
> the host keeps rescheduling reconnects instead of removing the controller.
> 
> Because nvme_tcp_consume_tls_record() returns -EKEYEXPIRED for TLS KeyUpdate
> records where reconnect is wanted, normalizing validation failures to -ENOKEY
> in nvme_tcp_tls_done() would avoid conflating the two.
> 

Correct, will be fixed in the next version.

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich
